From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Fri, 20 Dec 2024 13:07:56 +0000
Message-ID: <347825.rc1893920740@nixpkgs.nixlore.dev>
In-Reply-To: <347825.rc1893750991@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.rc1893750991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1893920740
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    outputHash =
> +      rec {
> +        x86_64-linux = "sha256-Rz+iKw4JDWtZOrCjs9sbHVw/bErAEY4TfoG+QfGKY94=";
> +        aarch64-linux = x86_64-linux;
> +        aarch64-darwin = "sha256-JGpRoIQrEI6crczHD62ZQO08GshBbzJC0dONYD69K/I=";
> +        x86_64-darwin = aarch64-darwin;

As for Darwin, I only use the [community builder](https://nix-community.org/community-builder/) to test stuff.
