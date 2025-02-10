From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Mon, 10 Feb 2025 22:03:05 +0000
Message-ID: <376129.rc1949962109@nixpkgs.nixlore.dev>
In-Reply-To: <376129.rc1949895272@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.rc1949895272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1949962109
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  pytestCheckHook,
> +  pytest-timeout,
> +  cython,
> +  numpy,
> +  scikit-image,
> +  scikit-learn,
> +  torchtnt-nightly,
> +  torchvision,

I've simply ordered all of the dependencies in the relevant list. I hope this is sufficient 🙈
