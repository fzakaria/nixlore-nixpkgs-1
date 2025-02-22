From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytr: 0.3.1 -> 0.4.1; python312Packages.hatch-babel: init at 0.1.2
Date: Sat, 22 Feb 2025 17:20:21 +0000
Message-ID: <384298.rc1966563411@nixpkgs.nixlore.dev>
In-Reply-To: <384298.patch.1fcc0d977272@nixpkgs.nixlore.dev>
References: <384298@nixpkgs.nixlore.dev> <384298.patch.1fcc0d977272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384298#discussion_r1966563411
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-babel/default.nix b/pkgs/development/python-modules/hatch-babel/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "hatch_babel" ];
> +
> +  meta = {
> +    description = "Hatch build-hook to compile Babel *.po files to *.mo files at build time";
> +    homepage = "https://github.com/NiklasRosenstein/hatch-babel";
> +    changelog = "https://github.com/NiklasRosenstein/hatch-babel/blob/${src.tag}/.changelog/${src.tag}.toml";
> +    license = lib.licenses.unfree;

```suggestion
    license = lib.licenses.unlicense;
```
