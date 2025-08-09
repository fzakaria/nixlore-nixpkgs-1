From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hyprpy: init at 0.2.0
Date: Sat, 09 Aug 2025 21:46:44 +0000
Message-ID: <370560.rc2264994359@nixpkgs.nixlore.dev>
In-Reply-To: <370560.patch.2b72dcdd1268@nixpkgs.nixlore.dev>
References: <370560@nixpkgs.nixlore.dev> <370560.patch.2b72dcdd1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370560#discussion_r2264994359
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyprpy/default.nix b/pkgs/development/python-modules/hyprpy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dependencies = [
> +    pydantic
> +  ];
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "hyprpy" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
with lib;  is outdate
