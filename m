From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-panel: unstable-2023-09-22 -> unstable-2023-11-13
Date: Fri, 10 Nov 2023 13:03:19 +0000
Message-ID: <266378.rc1389368012@nixpkgs.nixlore.dev>
In-Reply-To: <266378.rc1388408081@nixpkgs.nixlore.dev>
References: <266378@nixpkgs.nixlore.dev> <266378.rc1388408081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266378#discussion_r1389368012
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  justFlags = [
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-panel"

I respect that we have no full authoritative formatting rules, so I'm generally happy to let people format their own code however they want, but that's different to reformatting existing code to make it (IMO) less readable.
