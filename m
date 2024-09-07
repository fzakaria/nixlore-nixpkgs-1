From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Sat, 07 Sep 2024 05:51:11 +0000
Message-ID: <340011.rc1747962472@nixpkgs.nixlore.dev>
In-Reply-To: <340011@nixpkgs.nixlore.dev>
References: <340011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340011#discussion_r1747962472
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,103 @@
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
