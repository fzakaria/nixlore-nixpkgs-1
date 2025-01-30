From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parallel-ssh: init at 2.13.0 with dependencies
Date: Thu, 30 Jan 2025 00:40:43 +0000
Message-ID: <375143.rc1934860180@nixpkgs.nixlore.dev>
In-Reply-To: <375143.rc1933472638@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev> <375143.rc1933472638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143#discussion_r1934860180
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssh-python/default.nix b/pkgs/development/python-modules/ssh-python/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    cython
> +    openssl
> +    zlib
> +    libssh

Okay I think it should be correct this time. `cython` in `nativeBuildInputs`, libraries in `buildInputs`, after double checking the Python section.
