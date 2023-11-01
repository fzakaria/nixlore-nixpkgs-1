From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Wed, 01 Nov 2023 18:17:15 +0000
Message-ID: <264716.rc1379150125@nixpkgs.nixlore.dev>
In-Reply-To: <264716.rc1378364619@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.rc1378364619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1379150125
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-MtHsoZvUpYPQ5O9CJC7TwcOQOT4ATfyNpoozWYSlI7Q=";
> +    # Needed for setuptools-scm to detect version
> +    leaveDotGit = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools-scm
> +    python3.pkgs.pip

Done
