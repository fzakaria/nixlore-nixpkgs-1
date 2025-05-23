From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Fri, 23 May 2025 11:46:36 +0000
Message-ID: <409968.rc2104422163@nixpkgs.nixlore.dev>
In-Reply-To: <409968.patch.1e97453ed0ab@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev> <409968.patch.1e97453ed0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#discussion_r2104422163
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-gZgR9ABiMMxOm7mtDZRXV1WyFMS1DrNCel91QcdJgrs=";
> +  };
> +
> +  build-system = [ setuptools-scm ];
> +
> +  propagatedBuildInputs = [ tkinter ];
> +
> +  doCheck = true;

No need to set this due to
https://github.com/NixOS/nixpkgs/blob/7c90d7bf2fc6d61a5deab2ff8542f5ffe9697bb4/pkgs/development/interpreters/python/mk-python-derivation.nix#L389
