class Task < ApplicationRecord
  enum status: { todo: 0, in_progress: 1, done: 2 }

  validates :title, presence: true
  validates :status, presence: true
  validates :deadline, presence: true
  validate :deadline_cannot_be_in_the_past

  private

  def deadline_cannot_be_in_the_past
    if deadline.present? && deadline.to_date < Date.current
      errors.add(:deadline, "can't be in the past")
    end
  end
end
