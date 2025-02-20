From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.coiled: init at 1.79.2
Date: Thu, 20 Feb 2025 13:53:53 +0000
Message-ID: <383626.rc1963609296@nixpkgs.nixlore.dev>
In-Reply-To: <383626.rc1963427583@nixpkgs.nixlore.dev>
References: <383626@nixpkgs.nixlore.dev> <383626.rc1963427583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383626#discussion_r1963609296
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    typing-extensions
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [
> +    "coiled"
> +  ];
> +

Thanks @GaetanLepage !

I'm not sure if `pytest` is really needed as we are not sure regarding the test and which framework being used, but I have added your suggested change.
