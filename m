From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aigyminsper: init at 0.2.3
Date: Mon, 10 Mar 2025 16:38:12 +0000
Message-ID: <388726.rc1987656503@nixpkgs.nixlore.dev>
In-Reply-To: <388726.patch.1644fac84ee9@nixpkgs.nixlore.dev>
References: <388726@nixpkgs.nixlore.dev> <388726.patch.1644fac84ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388726#discussion_r1987656503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aigyminsper/default.nix b/pkgs/development/python-modules/aigyminsper/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-QIT6qeSfLOLNhn5CFIlKaKn/gvZDwcvFxJFvBTCwQ4g=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +

We are not running the tests https://github.com/Insper/ai_gym/tree/main/tests , do we?
