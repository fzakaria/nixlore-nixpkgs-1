From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Fri, 26 Apr 2024 14:08:35 +0000
Message-ID: <306548.rc1581091967@nixpkgs.nixlore.dev>
In-Reply-To: <306548.rc1581081670@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev> <306548.rc1581081670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#discussion_r1581091967
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -14,42 +12,41 @@
> [...]
>    src = fetchFromGitHub {
>      owner  = "Rafostar";
> -    repo   = pname;
> -    rev    = version;
> -    sha256 = "sha256-s+qdTq3/pHHstwr1W3Hs2Zje++iJFHM6hQTFoZD43bY=";
> +    repo   = "clapper";
> +    rev    = finalAttrs.version;
> +    sha256 = "sha256-5fD1OnVcY3ZC+QfoFqe2jV43/J36r85SpLUYF2ti7dY=";

fixed in https://github.com/NixOS/nixpkgs/pull/306548/commits/bd741c7110657bd9030b508bf881430fac781118
