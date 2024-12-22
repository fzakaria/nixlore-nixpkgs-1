From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 15:41:14 +0000
Message-ID: <309642.rc1894973904@nixpkgs.nixlore.dev>
In-Reply-To: <309642.rc1894972815@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev> <309642.rc1894972815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#discussion_r1894973904
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://framagit.org/tractor/carburetor/-/commit/620b70288942497abc20ad26c043b593f66e9e3b.diff";
> +      hash = "sha256-oFKLjvu+fwgyU4FIUb2K8jwXOP34P3pEazOhofwveJw=";
> +    })
> +  ];
> +

It fixed the issue you mentioned (I also had it)

https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2155262313
