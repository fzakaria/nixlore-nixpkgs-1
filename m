From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyton312Packages.arelle: 18.3 -> 2.30.25, unbreak, refactor
Date: Mon, 26 Aug 2024 12:22:34 +0000
Message-ID: <337284.rc1731162902@nixpkgs.nixlore.dev>
In-Reply-To: <337284.patch.43d0f16226c8@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev> <337284.patch.43d0f16226c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284#discussion_r1731162902
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -1,87 +1,144 @@
> [...]
>      homepage = "http://arelle.org/";
> -    license = licenses.asl20;
> -    platforms = platforms.all;
> -    maintainers = with maintainers; [ roberth ];
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      roberth
> +      tomasajt

Since I haven't been using or actively maintaining this, I should probably be more of a backup maintainer if anything.

```suggestion
      tomasajt
      roberth
```
