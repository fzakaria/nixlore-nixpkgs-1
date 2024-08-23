From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Fri, 23 Aug 2024 11:27:56 +0000
Message-ID: <302759.rc1728821935@nixpkgs.nixlore.dev>
In-Reply-To: <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1728821935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -1,98 +1,194 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      description = "A framework for Web Testing and Automation";
> +      homepage = "https://playwright.dev";
> +      license = "Apache-2.0";

```suggestion
      license = lib.licenses.asl20;
```
