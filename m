From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 25 Jun 2024 16:52:06 +0000
Message-ID: <320783.rc1653196239@nixpkgs.nixlore.dev>
In-Reply-To: <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653196239
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +        ''
> +      )
> +    ];
> +  };
> +
> +  preCheck = ''
> +    rm -r ${snakeCaseName}
> +  '';

Could you please leave a comment on why you are removing the directory here.
