From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 03 Dec 2024 22:22:02 +0000
Message-ID: <360310.rc1868441109@nixpkgs.nixlore.dev>
In-Reply-To: <360310.r2476835558@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.r2476835558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1868441109
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jfx-bridge/default.nix b/pkgs/development/python-modules/jfx-bridge/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace ./setup.py --subst-var-by version ${version}
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +

Upstream has tests (https://github.com/justfoxing/jfx_bridge/tree/master/jfx_bridge).
