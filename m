From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Fri, 12 Jul 2024 10:39:51 +0000
Message-ID: <325971.rc1675666021@nixpkgs.nixlore.dev>
In-Reply-To: <325971.patch.450aab327215@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev> <325971.patch.450aab327215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#discussion_r1675666021
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ++ textual.optional-dependencies.syntax;
> +
> +  pythonRelaxDeps = true;
> +
> +  pythonImportsCheck = [ "posting" ];
> +
> +  meta = {
> +    description = "The modern API client that lives in your terminal";

```suggestion
    description = "Modern API client that lives in your terminal";
```
