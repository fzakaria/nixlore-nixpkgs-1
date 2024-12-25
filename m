From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colo: init at 0.4.1
Date: Wed, 25 Dec 2024 03:51:43 +0000
Message-ID: <367664.rc1897081846@nixpkgs.nixlore.dev>
In-Reply-To: <367664.patch.0939c4c45c9b@nixpkgs.nixlore.dev>
References: <367664@nixpkgs.nixlore.dev> <367664.patch.0939c4c45c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367664#discussion_r1897081846
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colo/package.nix b/pkgs/by-name/co/colo/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "colo";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Aloso";
> +    repo = "colo";
> +    tag = "v${version}";
> +    sha256 = "sha256-ocGzZR4gM2sInXccbHxh7Vf0kcZTZOnVW0KM6zp/pR8=";

```suggestion
    hash = "sha256-ocGzZR4gM2sInXccbHxh7Vf0kcZTZOnVW0KM6zp/pR8=";
```
