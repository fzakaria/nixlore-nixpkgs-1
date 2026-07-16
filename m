From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Thu, 16 Jul 2026 21:13:44 +0000
Message-ID: <378389.rc3598964358@nixpkgs.nixlore.dev>
In-Reply-To: <378389.patch.62e477981263@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.patch.62e477981263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3598964358
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "logica" ];
> +
> +  meta = {
> +    description = "Declarative logic programming language for data manipulation";
> +    homepage = "https://logica.dev/";

```suggestion
    homepage = "https://logica.dev/";
    downloadPage = "https://github.com/evgskv/logica";
```
