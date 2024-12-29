From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nixos-24.11] mono: add mainProgram
Date: Sun, 29 Dec 2024 22:10:19 +0000
Message-ID: <369229.r2525011632@nixpkgs.nixlore.dev>
In-Reply-To: <369229@nixpkgs.nixlore.dev>
References: <369229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369229#pullrequestreview-2525011632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds worth backporting even if it didn't fix the channel.  I checked that it does fix
```bash
nix build -f pkgs/top-level/release.nix release-checks
```

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
