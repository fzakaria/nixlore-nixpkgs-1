From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamemode: D-Bus error
Date: Sun, 21 Jul 2024 02:24:18 +0000
Message-ID: <321951.c2241390606@nixpkgs.nixlore.dev>
In-Reply-To: <321951@nixpkgs.nixlore.dev>
References: <321951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321951#issuecomment-2241390606
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `gamemoded.service` running?

```
systemctl status --user gamemoded.service
```
