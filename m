From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Fri, 06 Sep 2024 11:53:40 +0000
Message-ID: <340011.rc1746997227@nixpkgs.nixlore.dev>
In-Reply-To: <340011.r2286075855@nixpkgs.nixlore.dev>
References: <340011@nixpkgs.nixlore.dev> <340011.r2286075855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340011#discussion_r1746997227
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-vM1XSACXzhIEZPXB+QnvN1nBDqQwzNCsZXhSwsHWXuU=";
> +  };
> +
> +  # Specify build-time dependencies
> +  nativeBuildInputs = with python3Packages; [
> +    makeWrapper # Used for wrapping executables
> +    setuptools # Required for Python packaging

```suggestion
    makeWrapper
    setuptools
```
Useless comments
