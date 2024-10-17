From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Thu, 17 Oct 2024 07:46:53 +0000
Message-ID: <284453.rc1804276874@nixpkgs.nixlore.dev>
In-Reply-To: <284453.rc1804214729@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.rc1804214729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1804276874
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    six
> +    toml
> +    isort
> +    black

It's an odd runtime dependency but build fails without it
```
       > Checking runtime dependencies for pyflyby-1.9.6-py3-none-any.whl
       >   - black not installed
```
