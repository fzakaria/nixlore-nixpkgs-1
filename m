From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 17:44:33 +0000
Message-ID: <325630.rc1676867240@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675561807@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675561807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676867240
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    pythonInputs = with python3.pkgs; [
> +      numpy
> +    ] ++ (extraPythonPackages python3.pkgs);
> +in
> +  stdenv.mkDerivation (finalAttrs: {
> +    pname = "otb";
> +    version = "9.0.0";
> +

Thanks @SuperSandro2000 !

I have fixed the formatting via `nixpkgs-fmt`
