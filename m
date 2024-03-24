From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 18:43:39 +0000
Message-ID: <298687.rc1536884556@nixpkgs.nixlore.dev>
In-Reply-To: <298687.rc1536875034@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev> <298687.rc1536875034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#discussion_r1536884556
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-keyfile/default.nix b/pkgs/development/python-modules/eth-keyfile/default.nix
> @@ -10,18 +11,22 @@
> [...]
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    hash = "sha256-JD4bRoD9L0JXcd+bTZrq/BkWw5QGzOi1RvoyLJC77kk=";
> +    hash = "sha256-797yhHuU9/lm96YKxl3SZ5IQAwDxDSYkLkiBdAHh0Uk=";
>    };
>  
> +  nativeBuildInputs = [
> +    setuptools-scm

what's the difference between setuptools and setuptools-scm, I saw somewhere else was setuptools-scm.
