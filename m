From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clicking on the weather button on gnome's calendar/notifications dropdown doesn't open Weather
Date: Thu, 21 Nov 2024 18:15:11 +0000
Message-ID: <357955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Title
## Steps To Reproduce

Steps to reproduce the behavior:

1. Open the notifications/calendar dropdown
2. Click on the weather button/panel
3. Nothing happens

## Expected behavior

The weather app opens

## Additional context

journalctl -e
```
nov 21 13:05:15 hostname dbus-daemon[3062]: [session uid=1000 pid=3062] Activating service name='org.gnome.Weather' requested by ':1.11' (uid=1000 pid=3431 comm="/nix/store/36yjhzacpy971k4ahdlbk7ymabdgkkag-gnome-" label="kernel")
nov 21 13:05:15 hostname dbus-daemon[3062]: [session uid=1000 pid=3062] Activated service 'org.gnome.Weather' failed: Failed to execute program org.gnome.Weather: No such file or directory

```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@jtojnar @bobby285271 @hedning @dasj19 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357955
