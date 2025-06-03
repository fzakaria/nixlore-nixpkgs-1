From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sortedl1: init at 1.0.1
Date: Tue, 03 Jun 2025 10:44:44 +0000
Message-ID: <402148.rc2123430020@nixpkgs.nixlore.dev>
In-Reply-To: <402148.rc2062570837@nixpkgs.nixlore.dev>
References: <402148@nixpkgs.nixlore.dev> <402148.rc2062570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402148#discussion_r2123430020
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sortedl1/default.nix b/pkgs/development/python-modules/sortedl1/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    scikit-learn
> +    scipy
> +  ];
> +
> +  pythonImportsCheck = [
> +    "sortedl1"
> +  ];
> +

I've added your suggestion, thanks!
