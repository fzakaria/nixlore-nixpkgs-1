From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax[lib]: 0.5.0 -> 0.5.1
Date: Tue, 25 Feb 2025 06:35:38 +0000
Message-ID: <384879.rc1969043270@nixpkgs.nixlore.dev>
In-Reply-To: <384879.rc1968742824@nixpkgs.nixlore.dev>
References: <384879@nixpkgs.nixlore.dev> <384879.rc1968742824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384879#discussion_r1969043270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/prefetch.sh b/pkgs/development/python-modules/jaxlib/prefetch.sh
> @@ -14,7 +14,6 @@ for py in "310" "311" "312" "313"; do
>      prefetch "$py" "x86_64-linux" "jaxlib-bin"
>      prefetch "$py" "aarch64-linux" "jaxlib-bin"
>      prefetch "$py" "aarch64-darwin" "jaxlib-bin"
> -    prefetch "$py" "x86_64-darwin" "jaxlib-bin"

Yes, we have removed them from the main derivation last update.
