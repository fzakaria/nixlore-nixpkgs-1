From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snort2: Remove snort2
Date: Wed, 21 May 2025 18:14:22 +0000
Message-ID: <409493.rc2100899809@nixpkgs.nixlore.dev>
In-Reply-To: <409493.patch.2ea95e874b70@nixpkgs.nixlore.dev>
References: <409493@nixpkgs.nixlore.dev> <409493.patch.2ea95e874b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409493#discussion_r2100899809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snort2/package.nix b/pkgs/by-name/sn/snort2/package.nix
> @@ -1,70 +0,0 @@
> [...]
> -  flex,
> -  bison,
> -  makeWrapper,
> -  libtirpc,
> -}:
> -
> -stdenv.mkDerivation (finalAttrs: {
> -  version = "2.9.20";

Can you add this to pkgs/top-level/aliases.nix as a removed package? Same as for the other one?
