From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.textual-dev: 1.2.1 -> 1.3.0
Date: Sat, 30 Dec 2023 09:53:46 +0000
Message-ID: <276088.rc1438536758@nixpkgs.nixlore.dev>
In-Reply-To: <276088.patch.5a59fa5f03e3@nixpkgs.nixlore.dev>
References: <276088@nixpkgs.nixlore.dev> <276088.patch.5a59fa5f03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276088#discussion_r1438536758
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "textual-dev";
> -  version = "1.2.1";
> +  version = "1.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/Textualize/textual-dev/commit/08f709f959abf9614f0d7541b4042b06a56d5b07
Besides this, [the diff](https://github.com/Textualize/textual-dev/compare/6afa9013a42cb18e9105e49d6a56874097f7c812...v1.3.0) looks fine to me.
