From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimx: unstable -> 8.0
Date: Fri, 23 Aug 2024 13:21:45 +0000
Message-ID: <336754.rc1728966750@nixpkgs.nixlore.dev>
In-Reply-To: <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev> <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754#discussion_r1728966750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -18,57 +21,31 @@ in stdenv.mkDerivation rec {
>      owner = "matlo";
>      repo = "GIMX";
>      rev = "58d2098dce75ed4c90ae649460d3a7a150f4ef0a";
> +    hash = "sha256-/9EYBrqHooXsB4gVfS/bBKyD8360QXOuYCGMjLHYbRY=";
>      fetchSubmodules = true;
> -    sha256 = "05kdv2qqr311c2p76hdlgvrq7b04vcpps5c80zn8b8l7p831ilgz";

Before it was more correct as a change to fetchSubmodules invalidates the hash
