From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: 0.9.1 -> 0.10.0
Date: Sat, 12 Dec 2026 12:28:34 +0000
Message-ID: <588102.rc4898485248@nixpkgs.nixlore.dev>
In-Reply-To: <588102.rc4788128865@nixpkgs.nixlore.dev>
References: <588102@nixpkgs.nixlore.dev> <588102.rc4788128865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588102#discussion_r4898485248
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
> @@ -64,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Daiger=true"
>  
>      (lib.strings.mesonEnable "testing" finalAttrs.finalPackage.doCheck)
> +
> +    "-Dmimalloc=disabled"

done
