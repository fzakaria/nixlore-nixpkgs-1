From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: 0.1.5 -> 0.1.6
Date: Fri, 19 Jul 2024 16:29:58 +0000
Message-ID: <328474.rc1684614399@nixpkgs.nixlore.dev>
In-Reply-To: <328474.patch.aa932ca39e65@nixpkgs.nixlore.dev>
References: <328474@nixpkgs.nixlore.dev> <328474.patch.aa932ca39e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328474#discussion_r1684614399
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
> @@ -18,25 +18,26 @@ let
> [...]
>    postPatch = ''
>      patchShebangs scripts/create-workspace-status.sh
> +    rm -f .bazelversion
>    '';
>  
>    fetchAttrs = {
>      sha256 = {
>        aarch64-linux = "sha256-jtItWNfl+ebQqU8VWmvLsgNYNARGxN8+CTBz2nZcBEY=";

For aarch64-linux, I get the new `sha256-38O9HPKMjqpNCO+kC8hUlsJAclONVCj3oj/iVRwOEDo=`
