From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:45:28 +0000
Message-ID: <354836.rc1835521576@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.6db69ed7a198@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.6db69ed7a198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835521576
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/darkgraylib/default.nix b/pkgs/development/python-modules/darkgraylib/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  optional-dependencies = {
> +    color = [ pygments ];
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-kwparametrize
> +    pkgs.git

```suggestion
    git
```
