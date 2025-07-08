From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update smtml and owi, remove unneeded deps for owi
Date: Tue, 08 Jul 2025 15:23:24 +0000
Message-ID: <423496.rc2192825927@nixpkgs.nixlore.dev>
In-Reply-To: <423496.patch.1df8245c2a52@nixpkgs.nixlore.dev>
References: <423496@nixpkgs.nixlore.dev> <423496.patch.1df8245c2a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423496#discussion_r2192825927
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
> @@ -10,16 +10,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ocamlpro";
>      repo = "owi";
> -    rev = "e4c2e85f1364714a77a925ec29321cf9b8fe90f4";
> +    rev = "bcd7d362ed165c542deb2d49da1d45296aa03277";
>      fetchSubmodules = true;
>      hash = "sha256-ewaAkSyxtiiE8WcHusOyZDesqI61kCEN3pMb99R7Dkw=";

This hash has to be changed too
