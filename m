From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Mon, 23 Jun 2025 11:44:49 +0000
Message-ID: <417209.rc2161420298@nixpkgs.nixlore.dev>
In-Reply-To: <417209.patch.337a911d3ba4@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev> <417209.patch.337a911d3ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#discussion_r2161420298
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    matplotlib
> +  ];
> +
> +optional-dependencies = {
> +  # slycot is not in nixpkgs
> +  # slycot = [ slycot ];
> +  cvxopt = [ cvxopt ];
> +};

my bad, the formatting got messed up
```suggestion
  optional-dependencies = {
    # slycot is not in nixpkgs
    # slycot = [ slycot ];
    cvxopt = [ cvxopt ];
  };
```
