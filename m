From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: fixup build by using cmake to 3.26 again
Date: Tue, 14 Nov 2023 06:50:15 +0000
Message-ID: <267297.c1809635348@nixpkgs.nixlore.dev>
In-Reply-To: <267297@nixpkgs.nixlore.dev>
References: <267297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267297#issuecomment-1809635348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we can make those `default.nix` just call some `generic.nix` with changed parameters, or even use `package.override { ... }`, right?
