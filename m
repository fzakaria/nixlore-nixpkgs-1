From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icon-pack: init at unstable-2023-11-07
Date: Wed, 08 Nov 2023 05:38:22 +0000
Message-ID: <266188.rc1386019288@nixpkgs.nixlore.dev>
In-Reply-To: <266188.r1719406867@nixpkgs.nixlore.dev>
References: <266188@nixpkgs.nixlore.dev> <266188.r1719406867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266188#discussion_r1386019288
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-plus-icon-pack/default.nix b/pkgs/data/icons/gruvbox-plus-icon-pack/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-KefCHHFtuh2wAGBq6hZr9DpuJ0W99ueh8i1K3tohgG8=";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];
> +
> +  propagatedBuildInputs = [ breeze-icons gnome-icon-theme hicolor-icon-theme ];
> +

```suggestion
dontBuild = true;
dontConfigure = true;
```
