From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.freeproxy: init at 1.1.1
Date: Tue, 09 Jul 2024 14:19:45 +0000
Message-ID: <325628.rc1670617041@nixpkgs.nixlore.dev>
In-Reply-To: <325628.patch.4ae0d2b8e07c@nixpkgs.nixlore.dev>
References: <325628@nixpkgs.nixlore.dev> <325628.patch.4ae0d2b8e07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325628#discussion_r1670617041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-1hTOMbsL1089/yPZbAIs5OgjtEzCBlFv2hGi+u4hV/k=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    #pip-chill

```suggestion
```
