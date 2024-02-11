From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Sun, 11 Feb 2024 03:20:02 +0000
Message-ID: <279434.c1937407463@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-1937407463
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `systemctl restart --user '*xdg*'` temporarily fixes it then it's a timing issue and env vars were imported into the systemd user environment after portal start. If that doesn't fix it, it's something else.
