From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Sat, 07 Sep 2024 19:52:21 +0000
Message-ID: <340365.rc1748935892@nixpkgs.nixlore.dev>
In-Reply-To: <340365.patch.78a71fc6deb8@nixpkgs.nixlore.dev>
References: <340365@nixpkgs.nixlore.dev> <340365.patch.78a71fc6deb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340365#discussion_r1748935892
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  pythonImportsCheck = [ "autogluon" ];
> +
> +  meta = with lib.maintainers; {
> +    description = "AutoML toolkit for deep learning";
> +    homepage = "https://github.com/autogluon/autogluon";
> +    license = lib.licenses.asl20;
> +    maintainers = [ maintainers.rrrodzilla ];

```suggestion
  meta = {
    description = "AutoML toolkit for deep learning";
    homepage = "https://github.com/autogluon/autogluon";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ rrrodzilla ];
```
