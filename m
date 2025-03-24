From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libical: 3.0.19 -> 3.0.20
Date: Mon, 24 Mar 2025 17:37:32 +0000
Message-ID: <392708.rc2010650569@nixpkgs.nixlore.dev>
In-Reply-To: <392708.patch.8c3a3572c338@nixpkgs.nixlore.dev>
References: <392708@nixpkgs.nixlore.dev> <392708.patch.8c3a3572c338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392708#discussion_r2010650569
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
> @@ -22,7 +22,7 @@
>  
>  stdenv.mkDerivation rec {

Good time to use `mkDerivation (finalAttrs:` over `rec`?
