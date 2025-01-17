From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docling: init at 2.17.0
Date: Fri, 17 Jan 2025 04:42:46 +0000
Message-ID: <359783.rc1919544455@nixpkgs.nixlore.dev>
In-Reply-To: <359783.rc1896523005@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev> <359783.rc1896523005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783#discussion_r1919544455
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docling/package.nix b/pkgs/by-name/do/docling/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      tesserocr
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "docling"
> +  ];
> +

I suspect some of you folks may want to check https://github.com/NixOS/nixpkgs/pull/374461 where I package pypdfium2. I need it for docling (which is needed for instructlab) too but decided not to boil an ocean in a single PR and post in pieces.
