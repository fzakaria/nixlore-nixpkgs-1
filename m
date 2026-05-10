From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sun, 10 May 2026 08:56:41 +0000
Message-ID: <371556.c4414889372@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4414889372
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current setup is on Sway 1.12-dev (Wayland). Here is what I got.

https://github.com/user-attachments/assets/3e4e2c34-d2e5-4af2-8f58-399d7310a5f6
```
nixpkgs on  pkg-wifiman [$]
❯ sudo result/bin/wifiman-desktopd &

nixpkgs on  pkg-wifiman [$]
✦ ❯ ./result/bin/wifiman-desktop
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 1540x989 at position (0, 0)

❯ env | grep GD
GDK_BACKEND=wayland
```
