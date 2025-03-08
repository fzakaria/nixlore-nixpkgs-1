From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Sat, 08 Mar 2025 23:11:51 +0000
Message-ID: <388201.rc1986172905@nixpkgs.nixlore.dev>
In-Reply-To: <388201.rc1986155975@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev> <388201.rc1986155975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#discussion_r1986172905
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -1,31 +1,55 @@
> [...]
> +    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "copilot-language-server";
>    version = "1.275.0";
>  
>    src = fetchurl {

Done.
