From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-instafix: init at 0.2.1
Date: Tue, 19 Dec 2023 17:59:46 +0000
Message-ID: <275402.rc1431766374@nixpkgs.nixlore.dev>
In-Reply-To: <275402.r1789445348@nixpkgs.nixlore.dev>
References: <275402@nixpkgs.nixlore.dev> <275402.r1789445348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275402#discussion_r1431766374
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fixup/package.nix b/pkgs/by-name/gi/git-fixup/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  inherit
> +    (lib)
> +    licenses
> +    maintainers
> +    ;
> +
> +  version = "0.1.8";
> +  pname = "git-fixup";

Why the separate binding for `pname`? It seems to only be used on 1 place.
