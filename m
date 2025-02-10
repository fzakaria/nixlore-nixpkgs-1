From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Mon, 10 Feb 2025 21:14:13 +0000
Message-ID: <376129.rc1949901835@nixpkgs.nixlore.dev>
In-Reply-To: <376129.rc1949895272@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.rc1949895272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1949901835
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

I intentionally left the pytest-timeout next to pytestCheckHook, if that's what you mean, because they're both pytest dependencies. I can move that down, but the rest is correct; I sort them using VSCode's `Sort Lines Ascending` Action.
