From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pilot-link: unbreak on GCC 14
Date: Sat, 03 May 2025 09:56:44 +0000
Message-ID: <402369.rc2072363494@nixpkgs.nixlore.dev>
In-Reply-To: <402369.rc2072300975@nixpkgs.nixlore.dev>
References: <402369@nixpkgs.nixlore.dev> <402369.rc2072300975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402369#discussion_r2072363494
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pilot-link/package.nix b/pkgs/by-name/pi/pilot-link/package.nix
> @@ -20,7 +20,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "pilot-link";
> -  version = "0.12.3-unstable-2022-09-26";
> +  version = "0.13.0-unstable-2022-09-26";
>  
>    src = fetchFromGitHub {
>      owner = "desrod";

"Also, I noticed that the tool reports its version as 0.13.0."
