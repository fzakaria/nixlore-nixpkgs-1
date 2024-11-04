From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materia-theme-transparent: init at 0-unstable-2024-03-22
Date: Mon, 04 Nov 2024 02:19:01 +0000
Message-ID: <343373.rc1827130899@nixpkgs.nixlore.dev>
In-Reply-To: <343373@nixpkgs.nixlore.dev>
References: <343373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343373#discussion_r1827130899
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-theme-transparent/default.nix b/pkgs/data/themes/materia-theme-transparent/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "materia-theme-transparent";
> +  version = "0-unstable-2021-03-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "ckissane";
> +    repo = pname;
> +    rev = "c5d95bbddd59a717bfc4976737af429a89ba74e0";
> +    sha256 = "sha256-dHcwPTZFWO42wu1LbtGCMm2w/YHbjSUJnRKcaFllUbs=";

```suggestion
    hash = "sha256-dHcwPTZFWO42wu1LbtGCMm2w/YHbjSUJnRKcaFllUbs=";
```
