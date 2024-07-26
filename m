From: "jukremer" <jukremer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Fri, 26 Jul 2024 17:42:14 +0000
Message-ID: <310701.rc1693407579@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1693407579
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwinput/default.nix b/pkgs/development/python-modules/pwinput/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # Requires graphical environment to use pyautogui
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Python module that masks password input";
> +    homepage = "https://github.com/asweigart/pwinput";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [bwkam];

```suggestion
    maintainers = with lib.maintainers; [ bwkam ];
```
