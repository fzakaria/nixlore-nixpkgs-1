From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Sun, 03 Mar 2024 19:57:02 +0000
Message-ID: <291763.rc1510375111@nixpkgs.nixlore.dev>
In-Reply-To: <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev> <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#discussion_r1510375111
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "flashgbx";
> +  version = "3.36";
> +
> +  src = fetchFromGitHub {
> +    repo = "FlashGBX";
> +    owner = "lesserkuma";
> +    rev = "${version}";

```suggestion
    rev = version;
```

there's no need to interpolate here
