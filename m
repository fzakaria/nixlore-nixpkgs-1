From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-flex_3: inits at version 3.2.11
Date: Tue, 11 Feb 2025 17:58:16 +0000
Message-ID: <381176.rc1951330322@nixpkgs.nixlore.dev>
In-Reply-To: <381176.patch.76d78dc988b9@nixpkgs.nixlore.dev>
References: <381176@nixpkgs.nixlore.dev> <381176.patch.76d78dc988b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381176#discussion_r1951330322
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-flex_3/package.nix b/pkgs/by-name/re/re-flex_3/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "reflex";
> +  version = "3.2.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "Genivia";
> +    repo = "RE-flex";
> +    rev = "v${version}";
> +    sha256 = "sha256-ZVa5C1JNmkzz2NhvQEhdVAmT2tBi/PfCEHtWQ/jxf2w=";

please use hash = "sha265..."
