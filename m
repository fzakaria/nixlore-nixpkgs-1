From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 14:23:45 +0000
Message-ID: <402086.rc2070330216@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2070328088@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2070328088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2070330216
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    owner = "apple";
> +    repo = "pkl";
> +    tag = finalAttrs.version;
> +    hash = "sha256-5MLSgG1JBxwMKvbp8lZytF7FdBPD0gQSJU+Woh+fCB8=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      pushd $out
> +      git rev-parse --short HEAD > .commit-hash

great thanks!
