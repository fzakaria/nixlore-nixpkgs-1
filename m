From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 16:51:19 +0000
Message-ID: <355563.rc1848718629@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.d7f6c92654e7@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.d7f6c92654e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848718629
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maseya-z3pr/default.nix b/pkgs/development/python-modules/maseya-z3pr/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "maseya-z3pr";
> +  version = "1.0.0.rc1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Maseya";
> +    repo = "z3pr-py";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
Nit
