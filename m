From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastmri: init at 0.3.0
Date: Sat, 11 Jan 2025 09:34:50 +0000
Message-ID: <372506.rc1911947040@nixpkgs.nixlore.dev>
In-Reply-To: <372506.rc1911895969@nixpkgs.nixlore.dev>
References: <372506@nixpkgs.nixlore.dev> <372506.rc1911895969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372506#discussion_r1911947040
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmri/default.nix b/pkgs/development/python-modules/fastmri/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    hash = "sha256-0IJV8OhY5kPWQwUYPKfmdI67TyYzDAPlwohdc0jWcV4=";
> +  };
> +
> +  # banding_removal folder also has a subfolder named "fastmri"
> +  # and np.product is substituted with np.prod in new numpy versions
> +  postPatch = ''
> +    substituteInPlace tests/test_math.py \
> +      --replace "np.product" "np.prod"

Done
