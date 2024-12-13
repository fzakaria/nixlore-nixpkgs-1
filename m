From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Fri, 13 Dec 2024 23:55:21 +0000
Message-ID: <347792.rc1884661277@nixpkgs.nixlore.dev>
In-Reply-To: <347792.rc1884656265@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev> <347792.rc1884656265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#discussion_r1884661277
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -9,44 +9,44 @@
> [...]
> -  version = "0-unstable-2024-06-18";
> +  pname = "muvm";
> +  version = "0.2.0";
>  
>    src = fetchFromGitHub {
> -    owner = "slp";
> +    owner = "AsahiLinux";
>      repo = pname;

Ok but we're using `buildRustPackage` which doesn't support `finalAttrs`, is there plans to make `buildRustPackage` support `finalAttrs` or has that already happened?
