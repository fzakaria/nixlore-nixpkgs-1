From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{everett,comet-ml,cometx}: init at {3.4.0,3.49.11,2.3.1}
Date: Thu, 26 Jun 2025 03:03:10 +0000
Message-ID: <419869.rc2168003931@nixpkgs.nixlore.dev>
In-Reply-To: <419869.patch.b20f397ed061@nixpkgs.nixlore.dev>
References: <419869@nixpkgs.nixlore.dev> <419869.patch.b20f397ed061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419869#discussion_r2168003931
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/everett/default.nix b/pkgs/development/python-modules/everett/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pytestCheckHook
> +    sphinx
> +  ];
> +
> +  pythonImportsCheck = [ "everett" ];
> +
> +  meta = {
> +    description = " Python configuration library for your app.";

no spacing or punctuation should be here
