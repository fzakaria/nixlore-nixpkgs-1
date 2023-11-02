From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: Make compatible with NIXOS_OZONE_WL
Date: Thu, 02 Nov 2023 15:38:16 +0000
Message-ID: <264654.c1790976580@nixpkgs.nixlore.dev>
In-Reply-To: <264654@nixpkgs.nixlore.dev>
References: <264654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264654#issuecomment-1790976580
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can go ahead and apply&rebase @eclairevoyant's review, it seems to be the current consensus on what flags to pass[^1]. I'll test on a nested sway once we're there.

[^1]: [arch wiki](https://wiki.archlinux.org/title/Wayland#Command_line_flags) and it's more popular in nixpkgs.
