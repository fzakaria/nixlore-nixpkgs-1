From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synchrony: init at 2.4.5
Date: Tue, 12 Nov 2024 17:43:23 +0000
Message-ID: <352833.rc1838527066@nixpkgs.nixlore.dev>
In-Reply-To: <352833.rc1825692909@nixpkgs.nixlore.dev>
References: <352833@nixpkgs.nixlore.dev> <352833.rc1825692909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352833#discussion_r1838527066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synchrony/package.nix b/pkgs/by-name/sy/synchrony/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    runHook postFixup
> +  '';
> +
> +  passthru = {
> +    tests.deobfuscate =
> +      let
> +        obfuscated = fetchurl {

I would suggest to not commit the deobfuscate version at all and just check if it works.
