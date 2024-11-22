From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnlpy: init at 0.1.5
Date: Fri, 22 Nov 2024 14:30:22 +0000
Message-ID: <281134.rc1854003178@nixpkgs.nixlore.dev>
In-Reply-To: <281134.rc1853848130@nixpkgs.nixlore.dev>
References: <281134@nixpkgs.nixlore.dev> <281134.rc1853848130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281134#discussion_r1854003178
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgnlpy/default.nix b/pkgs/development/python-modules/wgnlpy/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pyroute2
> +  ];
> +
> +  pythonImportsCheck = [
> +    "wgnlpy"
> +    "wgnlpy.nlas"
> +  ];
> +

Not recommended if `checkPhase` doesn't bring much overhead, as this is more likely to be ignored even after an update with tests added.
