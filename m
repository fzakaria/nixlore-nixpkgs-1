From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Fri, 12 Jul 2024 09:11:20 +0000
Message-ID: <325630.rc1675561807@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1675561807
X-GitHub-Login: SuperSandro2000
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

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "otb";
  version = "9.0.0";

```

please fix the remaining file, too
