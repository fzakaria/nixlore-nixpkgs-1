From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.srctools: init at 2.6.0
Date: Fri, 04 Jul 2025 23:09:55 +0000
Message-ID: <422236.rc2186185394@nixpkgs.nixlore.dev>
In-Reply-To: <422236.rc2185755613@nixpkgs.nixlore.dev>
References: <422236@nixpkgs.nixlore.dev> <422236.rc2185755613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422236#discussion_r2186185394
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srctools/default.nix b/pkgs/development/python-modules/srctools/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cython_3_1
> +  ];
> +
> +  dependencies = [
> +    attrs
> +    useful-types
> +  ];
> +

Thank you for that!
