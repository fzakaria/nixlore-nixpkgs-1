From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 17:25:49 +0000
Message-ID: <328764.rc1685781782@nixpkgs.nixlore.dev>
In-Reply-To: <328764.patch.ceb2d0c69346@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev> <328764.patch.ceb2d0c69346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#discussion_r1685781782
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pp/ppfetch/package.nix b/pkgs/by-name/pp/ppfetch/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "ppfetch";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "yael333";
> +    repo = "ppfetch";
> +    rev = version;

_v.s._
```suggestion
    rev = finalAttrs.version;
```
