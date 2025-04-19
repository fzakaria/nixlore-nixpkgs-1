From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpod-desktop: refactor; devpod{,-desktop}: 0.5.20 -> 0.6.15
Date: Sat, 19 Apr 2025 17:54:08 +0000
Message-ID: <341884.c2816804240@nixpkgs.nixlore.dev>
In-Reply-To: <341884@nixpkgs.nixlore.dev>
References: <341884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341884#issuecomment-2816804240
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhhh... my `~/.local/share/sh.loft.devpod/logs/DevPod.log.log` file takes up 76GBs.

All of the lines are this:
`[2025-04-19][17:51:22][devpod_desktop::updates][ERROR] Failed to get updater`

I think I will have to patch this.
