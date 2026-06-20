-- Human-like movement additions for Bot Slap Farm
-- Insert these near your configuration section

local Humanize = {
    RandomJumpChance = 0.015,
    RandomPauseChance = 0.01,
    MinPause = 0.15,
    MaxPause = 0.6,
    StrafeChance = 0.03,
}

local LastHumanAction = 0

local function HumanMovement(Humanoid)
    if not Humanoid or Humanoid.Health <= 0 then
        return
    end

    local now = tick()

    if now - LastHumanAction < 0.25 then
        return
    end

    if math.random() < Humanize.RandomJumpChance then
        Humanoid.Jump = true
        LastHumanAction = now
        return
    end

    if math.random() < Humanize.RandomPauseChance then
        task.wait(math.random(
            Humanize.MinPause * 100,
            Humanize.MaxPause * 100
        ) / 100)
        LastHumanAction = now
        return
    end

    if math.random() < Humanize.StrafeChance then
        Humanoid:Move(Vector3.new(
            math.random(-1, 1),
            0,
            math.random(-1, 1)
        ), true)
        LastHumanAction = now
    end
end

-- Call this inside your main behavior loop:
-- HumanMovement(LocalHumanoid)

-- Optional: slightly randomize walkspeed
-- LocalHumanoid.WalkSpeed = Speed + math.random(-2, 2)
