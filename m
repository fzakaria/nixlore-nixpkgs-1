From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Sun, 03 Nov 2024 19:37:58 +0000
Message-ID: <336992.rc1827051775@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.baf95f5e96f9@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.baf95f5e96f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1827051775
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyclang/default.nix b/pkgs/development/python-modules/pyclang/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "pyclang" ];
> +
> +  meta = {
> +    description = "Clang Tidy Runner";

description should not repeat package name.
