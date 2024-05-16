From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sfml: 2.5.1 -> 2.6.1; csfml: 2.5.2 -> 2.6.1
Date: Thu, 16 May 2024 09:57:27 +0000
Message-ID: <312161.rc1603030519@nixpkgs.nixlore.dev>
In-Reply-To: <312161.patch.5a41764d25e6@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev> <312161.patch.5a41764d25e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161#discussion_r1603030519
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
> @@ -2,16 +2,19 @@
> [...]
>    pname = "csfml";
> -  version = "2.5.2";
> +  version = "2.6.0";
>    src = fetchFromGitHub {
>      owner = "SFML";
>      repo  = "CSFML";
>      rev   = version;
> -    sha256 = "sha256-A5C/4SnxUX7mW1wkPWJWX3dwMhrJ79DkBuZ7UYzTOqE=";

use `finalAttrs.version`
