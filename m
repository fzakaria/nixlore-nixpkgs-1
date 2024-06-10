From: "perstarkse" <perstarkse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: init at 2023.6.11
Date: Mon, 10 Jun 2024 17:49:08 +0000
Message-ID: <291516.rc1633628212@nixpkgs.nixlore.dev>
In-Reply-To: <291516.rc1615678821@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev> <291516.rc1615678821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516#discussion_r1633628212
X-GitHub-Login: perstarkse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pname = "epy_reader";
> +    hash = "sha256-gel503e8DXjrMJK9lpAZ6GxQsrahKX+SjiyRwKbiJUY=";
> +  };
> +
> +  nativeBuildInputs = [ python3Packages.setuptools ];
> +
> +  # Project has no tests
> +  pythonImportsCheck = false;

Manually tested and seems the packages are possible to import.
