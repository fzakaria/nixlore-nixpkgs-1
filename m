From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Tue, 11 Jun 2024 22:08:15 +0000
Message-ID: <310880.c2161682589@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2161682589
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehm... no? I have been using xss-lock with startx for years.
@presto8 what was your issue?

EDIT: If I were to guess... did you import the DISPLAY into systemd from you xinitrc?
```
systemctl --user import-environment DISPLAY
systemctl --user start nixos-fake-graphical-session.target
```
