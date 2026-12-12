From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Sat, 12 Dec 2026 04:22:48 +0000
Message-ID: <578640.rc4896817534@nixpkgs.nixlore.dev>
In-Reply-To: <578640.rc4403505510@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.rc4403505510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4896817534
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +    deleteVendor ? false,
> +
> +    # Whether to fetch (go mod download) and proxy the vendor directory.
> +    proxyVendor ? false,
> +
> +    nativeBuildInputs ? [ ],
> +
> +    ...

I see.
