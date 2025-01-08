From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] image/images: Adapt remaining images to system.build.image & normalized filenames,
Date: Wed, 08 Jan 2025 10:02:51 +0000
Message-ID: <359345.c2577271297@nixpkgs.nixlore.dev>
In-Reply-To: <359345@nixpkgs.nixlore.dev>
References: <359345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359345#issuecomment-2577271297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can build the thing e.g. by
```bash
nix-build nixos/release.nix -A iso_minimal.x86_64-linux
```
