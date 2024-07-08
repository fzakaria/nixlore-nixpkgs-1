From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 14:32:43 +0000
Message-ID: <325541.rc1668759794@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.a3645d08b40a@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.a3645d08b40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668759794
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "translate" ];
> +
> +  meta = with lib; {
> +    description = "Useful localization tools for building localization & translation systems";
> +    homepage = https://toolkit.translatehouse.org/;

```suggestion
    homepage = "https://toolkit.translatehouse.org/";
```
