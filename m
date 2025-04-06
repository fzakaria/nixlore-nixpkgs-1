From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Sun, 06 Apr 2025 04:46:57 +0000
Message-ID: <390706.rc2030036646@nixpkgs.nixlore.dev>
In-Reply-To: <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2030036646
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -51,22 +51,23 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/root-project/root";
> +    rev = "f89db46cc0400b6e6b6e3c86f023854d36f7ce95";
> +    hash = "sha256-HgAaTdL2/J/fprN9IbEj6apkaGkXyW4bo3zxStqRGIY=";
>    };
>  
>    clad_src = fetchgit {
>      url = "https://github.com/vgvassilev/clad";

```suggestion
  clad_src = fetchFromGitHub {
    owner = "vgvassilev";
    repo = "clad";
```
