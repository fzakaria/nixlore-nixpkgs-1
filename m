From: "StefanoDeVuono" <StefanoDeVuono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Wed, 12 Mar 2025 23:14:09 +0000
Message-ID: <385730.rc1992417451@nixpkgs.nixlore.dev>
In-Reply-To: <385730.rc1980165808@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.rc1980165808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r1992417451
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus/package.nix b/pkgs/by-name/xe/xeus/package.nix
> @@ -11,13 +11,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "jupyter-xeus";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-D/dJ0SHxTHJw63gHD6FRZS7O2TVZ0voIv2mQASEjLA8=";
> +    repo = "xeus";
> +    rev = "5.1.1";

Thanks. Also, changing  repo to `pname`:
```
    repo = pname;
    tag = version;
```
