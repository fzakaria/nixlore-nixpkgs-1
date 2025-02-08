From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustPlatform.fetchCargoTarball: deprecate
Date: Sat, 08 Feb 2025 09:26:12 +0000
Message-ID: <378288.c2644744257@nixpkgs.nixlore.dev>
In-Reply-To: <378288@nixpkgs.nixlore.dev>
References: <378288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378288#issuecomment-2644744257
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais as far as I understand, using `buildRustPackage` without `useFetchCargoVendor` is deprecated?

This throws a warning for some reason
https://github.com/catppuccin/nix/blob/7f2e0e709ad3e47a2ae0e735168438144c134947/pkgs/whiskers/package.nix
