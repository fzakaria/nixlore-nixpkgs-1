From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-pomodoro-watcher: init at 0-unstable-2023-12-20
Date: Sat, 23 Nov 2024 13:43:59 +0000
Message-ID: <356954.c2495484556@nixpkgs.nixlore.dev>
In-Reply-To: <356954@nixpkgs.nixlore.dev>
References: <356954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356954#issuecomment-2495484556
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with:
```
$ nix-shell  -p gnome-pomodoro gnome-pomodoro-watcher
[nixpkgs]$ gnome-pomodoro &
[nixpkgs]$ gnome-pomodoro-watcher
```
