From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: 1.5.6 -> 1.5.9
Date: Fri, 04 Apr 2025 16:13:06 +0000
Message-ID: <393033.c2779204044@nixpkgs.nixlore.dev>
In-Reply-To: <393033@nixpkgs.nixlore.dev>
References: <393033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393033#issuecomment-2779204044
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming you used the update script. If not, this is the easy way to update:
`nix-shell maintainers/scripts/update.nix --argstr package windsurf`

Then test it with:
`NIXPKGS_ALLOW_UNFREE=1 nix-build -A windsurf`
