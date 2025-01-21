From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-gg: init at 0.1.1
Date: Tue, 21 Jan 2025 02:50:24 +0000
Message-ID: <374196.rc1922997916@nixpkgs.nixlore.dev>
In-Reply-To: <374196.patch.426eb62a5d91@nixpkgs.nixlore.dev>
References: <374196@nixpkgs.nixlore.dev> <374196.patch.426eb62a5d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374196#discussion_r1922997916
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-gg/package.nix b/pkgs/by-name/ca/cargo-gg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.1.1";
> +
> +  src = fetchCrate {
> +    inherit version;
> +    pname = "cargo-gg";
> +    hash = "sha256-O8RwD3M7MGLyTIRqWRfKoDmaaT+ylxM4e4PcayyrA+c=";
> +  };
> +

fetchFromGitLab or fetchGit is preferred

https://gitlab.scd31.com/stephen/cargo-gg
