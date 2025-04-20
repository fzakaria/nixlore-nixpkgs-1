From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: init at 3.18
Date: Sun, 20 Apr 2025 16:01:08 +0000
Message-ID: <400133.rc2051755896@nixpkgs.nixlore.dev>
In-Reply-To: <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
References: <400133@nixpkgs.nixlore.dev> <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400133#discussion_r2051755896
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7282,6 +7282,14 @@ self: super: with self; {
>  
>    kaggle = callPackage ../development/python-modules/kaggle { };
>  
> +  kahip = toPythonModule (
> +    pkgs.kahip.override {
> +      pythonSupport = true;
> +      python3 = python;

```suggestion
```
