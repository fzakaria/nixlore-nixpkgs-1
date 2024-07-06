From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 14:34:52 +0000
Message-ID: <307880.rc1667375867@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667252784@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667252784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667375867
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apple-oss-distributions";
> +    repo = "ld64";
> +    rev = "ld64-${finalAttrs.version}";
> +    hash = "sha256-hLkfqgBwVPlO4gfriYOawTO5E1zSD63ZcNetm1E5I70";
> +  };
> +
> +  sourceRoot = "source";

I dropped it. This was an artifact of earlier versions of the derivation where I tried to use `srcs` for the vendored headers, but it doesn’t do that now.
