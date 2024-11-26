From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pygerber: init at 2.4.2, pytest-lsp: init at 0.4.3
Date: Tue, 26 Nov 2024 22:45:09 +0000
Message-ID: <359437.rc1859328668@nixpkgs.nixlore.dev>
In-Reply-To: <359437.patch.a7229e079357@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev> <359437.patch.a7229e079357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437#discussion_r1859328668
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygerber/default.nix b/pkgs/development/python-modules/pygerber/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      pygments
> +      shapely
> +    ];
> +  };
> +
> +  pythonImportsCheck = [ "pygerber" ];
> +
> +  meta = with lib; {

`with lib` is deprecated #208242
