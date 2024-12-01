From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Easy Effects 7.1.9: enabling "delay effect" blocks output of audio
Date: Sun, 01 Dec 2024 06:33:42 +0000
Message-ID: <360684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360684
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Enabling the "delay effect" in Easy Effects 7.1.9 blocks all audio from being outputted from the "delay effect" module.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Open Easy Effects pkg
2. Click on the "output" tab at the top
3. Click on "Effects" on the bottom
4. Add the effect "Delay"
5. Play audio through Easy Effects (notably "easy effect sink")
6. Input will have signal, but output will not have signal due to "delay effect" is enabled

## Expected behavior

Audio will not pass through delay effect when the delay effect is enabled.
Disabling/bypassing the delay effect will allow audio to go

## Screenshots

[Screencast_20241130_221532.webm](https://github.com/user-attachments/assets/5550b463-32dc-460a-a433-e278233d14e4)

## Additional context

NixOS channel 24.11 stable

## Metadata

## Notify maintainers
@getchoo

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360684
