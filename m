From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: 0.1.4 -> 0.2.4
Date: Thu, 15 Feb 2024 23:10:12 +0000
Message-ID: <287495.rc1491775247@nixpkgs.nixlore.dev>
In-Reply-To: <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
References: <287495@nixpkgs.nixlore.dev> <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287495#discussion_r1491775247
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -9,22 +9,23 @@
> [...]
> +  version = "0.2.4";
> +  name = "${pname}-${version}";
>  
>    src = fetchurl {
>      aarch64-darwin = {
>        url = "https://github.com/spacedriveapp/spacedrive/releases/download/${version}/Spacedrive-darwin-aarch64.dmg";
> -      hash = "sha256-gKboB5W0vW6ssZHRRivqbVPE0d0FCUdiNCsP0rKKtNo=";
> +      sha256 = "ad5466961b2fbc5151af78215f472f7dc24edd695b68d341a3eaf8239e7a6048";

I can't find the exact reference but IIRC `hash` is preferred over `sha256`
