From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadabra2: init at 2.5.14
Date: Tue, 30 Dec 2025 01:53:30 +0000
Message-ID: <376756.rc2652062018@nixpkgs.nixlore.dev>
In-Reply-To: <376756.patch.85fe18fe7ad6@nixpkgs.nixlore.dev>
References: <376756@nixpkgs.nixlore.dev> <376756.patch.85fe18fe7ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376756#discussion_r2652062018
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +      mpmath
> +      sympy
> +      gmpy2
> +    ]
> +  );
> +
> +  pname = "cadabra2";
> +  version = "2.5.10";

https://github.com/kpeeters/cadabra2/releases/tag/2.5.14
