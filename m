From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 15:07:57 +0000
Message-ID: <324911.c2308888817@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2308888817
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems like it doesn't work with the `vga=ask` dom0 parameter. A shame, since it was the only thing that properly identified my monitor's resolution.

Oddly enough, when booting Xen wasn't working, the parameter would still fix the resolution, and booting into NixOS normally after trying a failing Xen entry would load plymouth with the 2560x1080 resolution instead of the usual 640x480.
