From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnop: init at 0-unstable-2022-09-04
Date: Sat, 26 Apr 2025 10:12:39 +0000
Message-ID: <393017.rc2061250887@nixpkgs.nixlore.dev>
In-Reply-To: <393017.rc2060000732@nixpkgs.nixlore.dev>
References: <393017@nixpkgs.nixlore.dev> <393017.rc2060000732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393017#discussion_r2061250887
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnop/package.nix b/pkgs/by-name/li/libnop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  # Since this is a header-only library, we can skip build phase
> +  # and just install the headers directly
> +  dontBuild = true;
> +
> +  # Skip the tests to avoid compilation errors
> +  doCheck = false;

Yes, just add compile flags. They are for the tests that don't end up in the output, but sure.
