From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piglit: unstable-2020-10-23 -> unstable-2025-04-15
Date: Tue, 22 Apr 2025 18:01:09 +0000
Message-ID: <400721.rc2054597697@nixpkgs.nixlore.dev>
In-Reply-To: <400721.rc2053776638@nixpkgs.nixlore.dev>
References: <400721@nixpkgs.nixlore.dev> <400721.rc2053776638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400721#discussion_r2054597697
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piglit/package.nix b/pkgs/by-name/pi/piglit/package.nix
> @@ -22,21 +29,25 @@
>  
>  stdenv.mkDerivation {
>    pname = "piglit";
> -  version = "unstable-2020-10-23";
> +  version = "unstable-2025-04-10";

Ah, good catch!
