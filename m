From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: My shells print spurious "10;rgb:ffff/ffff/ffff11;rgb:0000/0000/0000" sequences for no apparent reason
Date: Tue, 12 Mar 2024 16:46:12 +0000
Message-ID: <295359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295359
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a week or two, strange control sequences started to appear in my shells when I open up a new window:

    10;rgb:ffff/ffff/ffff11;rgb:0000/0000/0000

I have no clue where these sequences come from. It looks like maybe an update to Xorg or urxvt has added a new feature that my setup can't cope with. I tried searching for this sequence via Google but couldn't find anything. Or maybe my termcap file needs an update? Anyhow, I haven't changed my X/zsh setup in years, but now this strange phenomenon appeared on all NixOS machines I use. Has anyone else seen this? Does anyone have an idea what might cause these things to happen?

Screenshot:

![screenshot](https://github.com/NixOS/nixpkgs/assets/28323/893527e1-4112-411a-bfa0-6c961eaec792)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295359
