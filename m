From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZapZap shows incorrect system time in messages
Date: Tue, 03 Dec 2024 21:05:14 +0000
Message-ID: <361558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361558
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Zapzap from the unstable repo will show incorrect system time in messages. This most often occurs if the application has been left running for long periods of time without quitting. Generally, for at least a day or two.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch zapzap unstable
2. Engage in a conversation
3. Leave the application open for a few days and when you return it should show wrong times on the next message you send.

## Expected behavior

The time should always be synced with the system time.


## Additional context

I use zapzap from unstable repo.


## Notify maintainers
@hatch01

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361558
