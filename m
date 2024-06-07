From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-logging-loki: init at 0.3.1
Date: Fri, 07 Jun 2024 08:05:34 +0000
Message-ID: <317319.rc1630811446@nixpkgs.nixlore.dev>
In-Reply-To: <317319.patch.29dad86f17c3@nixpkgs.nixlore.dev>
References: <317319@nixpkgs.nixlore.dev> <317319.patch.29dad86f17c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317319#discussion_r1630811446
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-logging-loki/default.nix b/pkgs/development/python-modules/python-logging-loki/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "python-logging-loki";
> +    rev = "v${version}";
> +    hash = "sha256-1qHuv+xzATo11au+QAhD1lHcLJtnVKZDdQDGohHUhiI=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

Doesn't seem to be needed.

```suggestion
```
