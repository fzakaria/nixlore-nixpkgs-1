From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Mon, 16 Dec 2024 21:45:24 +0000
Message-ID: <365681.rc1887622648@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.c0f482463366@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.c0f482463366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887622648
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cobble/default.nix b/pkgs/development/python-modules/cobble/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [

I was not able to run the test in this project, same for a few others, some help would be needed.
