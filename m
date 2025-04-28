From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.coiled: init at 1.79.2
Date: Mon, 28 Apr 2025 12:58:06 +0000
Message-ID: <383626.rc2063602885@nixpkgs.nixlore.dev>
In-Reply-To: <383626.rc2063548721@nixpkgs.nixlore.dev>
References: <383626@nixpkgs.nixlore.dev> <383626.rc2063548721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383626#discussion_r2063602885
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "Python client for coiled.io dask clusters";
> +    homepage = "https://www.coiled.io/";
> +    license = lib.licenses.bsd3;

You are right. I missed that during the review.
Opened https://github.com/NixOS/nixpkgs/pull/402534.
