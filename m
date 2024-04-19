From: "katanallama" <katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.ydata-profiling: init at 4.7.0
Date: Fri, 19 Apr 2024 11:37:43 +0000
Message-ID: <303350.rc1572240717@nixpkgs.nixlore.dev>
In-Reply-To: <303350.rc1568201262@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev> <303350.rc1568201262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350#discussion_r1572240717
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    hash = "sha256-SZzDXm+faAvrfSOT0fwwAf9IH7upNybwKxbjw1CrHj8=";
> +  };
> +
> +  propagatedBuildInputs = [ attrs multimethod networkx numpy pandas ];
> +
> +  nativeCheckInputs =
> +    [ pytestCheckHook imagehash ]
> +    ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

It's been updated
