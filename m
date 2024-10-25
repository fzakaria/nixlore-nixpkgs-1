From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: init at 0.4.3
Date: Fri, 25 Oct 2024 10:51:22 +0000
Message-ID: <350550.rc1816469905@nixpkgs.nixlore.dev>
In-Reply-To: <350550.patch.2367be910aab@nixpkgs.nixlore.dev>
References: <350550@nixpkgs.nixlore.dev> <350550.patch.2367be910aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350550#discussion_r1816469905
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    markupsafe
> +    pyopenssl
> +    pyparsing
> +    pysocks
> +    pyspnego
> +    requests
> +    requests-ntlm
> +    setuptools

`setuptools` should probably be in `build-system` instead, as we don't want to propagate this.
