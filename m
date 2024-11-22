From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnlpy: init at 0.1.5
Date: Fri, 22 Nov 2024 14:32:35 +0000
Message-ID: <281134.rc1854006284@nixpkgs.nixlore.dev>
In-Reply-To: <281134.rc1853848130@nixpkgs.nixlore.dev>
References: <281134@nixpkgs.nixlore.dev> <281134.rc1853848130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281134#discussion_r1854006284
X-GitHub-Login: FliegendeWurst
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

Well, Python tests don't really run without pytest or another test runner. In my opinion it is good to document why the package does not run tests.
