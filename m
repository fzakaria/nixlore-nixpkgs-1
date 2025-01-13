From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binwalk: add missing dependencies & versionCheckHook
Date: Mon, 13 Jan 2025 15:21:02 +0000
Message-ID: <373404.c2587406395@nixpkgs.nixlore.dev>
In-Reply-To: <373404@nixpkgs.nixlore.dev>
References: <373404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373404#issuecomment-2587406395
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still needs [srec2bin](https://github.com/NixOS/nixpkgs/pull/370834) to be merged and included,
or for the next tag of binwalk to come out which replaces it with [srec_cat](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/sr/srecord/package.nix).
