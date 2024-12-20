From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Fri, 20 Dec 2024 14:07:36 +0000
Message-ID: <347825.rc1893984564@nixpkgs.nixlore.dev>
In-Reply-To: <347825.rc1893750991@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.rc1893750991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1893984564
X-GitHub-Login: oddlama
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

Actually i misread, they only differ for darwin. The community builders are a good suggestion, I'll look into those.
