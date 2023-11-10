From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Fri, 10 Nov 2023 00:45:55 +0000
Message-ID: <264716.rc1388741806@nixpkgs.nixlore.dev>
In-Reply-To: <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1388741806
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "will8211";
> +    repo = pname;
> +    rev = "65793c237553bf657af2f2248d2a2dc84169f5c4";
> +    hash = "sha256-MtHsoZvUpYPQ5O9CJC7TwcOQOT4ATfyNpoozWYSlI7Q=";
> +  };
> +
> + installPhase = ''

Just an indentation fix:

```suggestion
  installPhase = ''
```
