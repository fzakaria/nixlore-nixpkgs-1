From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Mon, 23 Jun 2025 11:47:22 +0000
Message-ID: <417209.rc2161424466@nixpkgs.nixlore.dev>
In-Reply-To: <417209.rc2161420298@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev> <417209.rc2161420298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#discussion_r2161424466
X-GitHub-Login: Peter3579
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

No problem at all. Will fix this...
I also have a package for the slycot library in a drafty state. But I wanted to get this one trough first.
