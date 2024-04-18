From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scalafix: 0.10.0 -> 0.12.0
Date: Thu, 18 Apr 2024 05:31:23 +0000
Message-ID: <301909.rc1570005899@nixpkgs.nixlore.dev>
In-Reply-To: <301909.patch.1076af3b622c@nixpkgs.nixlore.dev>
References: <301909@nixpkgs.nixlore.dev> <301909.patch.1076af3b622c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301909#discussion_r1570005899
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
> @@ -1,47 +1,52 @@
> [...]
> -  };
> -}
> +    meta = with lib; {
> +      description = "Refactoring and linting tool for Scala";
> +      mainProgram = "scalafix";
> +      homepage = "https://scalacenter.github.io/scalafix/";
> +      license = licenses.bsd3;
> +      maintainers = [maintainers.tomahna];

```suggestion
      maintainers = [maintainers.tomahna];
      sourceProvenance = with sourceTypes; [ binaryBytecode ];
```
