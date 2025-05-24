From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cs50: init at 9.4.0
Date: Sat, 24 May 2025 17:48:06 +0000
Message-ID: <410240.rc2105893410@nixpkgs.nixlore.dev>
In-Reply-To: <410240.patch.f84a5f1265bc@nixpkgs.nixlore.dev>
References: <410240@nixpkgs.nixlore.dev> <410240.patch.f84a5f1265bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410240#discussion_r2105893410
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cs50/default.nix b/pkgs/development/python-modules/cs50/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [ "cs50" ];
> +
> +  meta = {
> +    description = "CS50 Library for Python";
> +    homepage = "https://github.com/cs50/python-cs50/";
> +    changelog = "https://github.com/cs50/python-cs50/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.amadejkastelic ];

please, add me as a maintainer as well. I will be starting at Harvard this fall and will take this course.
```suggestion
    maintainers = with lib.maintainers; [ amadejkastelic ethancedwards8 ];
```
