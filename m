From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli,tctl: pack as two seperated packages
Date: Sun, 06 Oct 2024 11:40:40 +0000
Message-ID: <342695.rc1789045448@nixpkgs.nixlore.dev>
In-Reply-To: <342695.rc1789040474@nixpkgs.nixlore.dev>
References: <342695@nixpkgs.nixlore.dev> <342695.rc1789040474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342695#discussion_r1789045448
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-y0C2z2iMMQSG5+xGngZ98+ixIgbvaQxPdAWuPbEbBAY=";
> +  };
> +
> +  vendorHash = "sha256-zhGqDHdVGg7eGnw5L3eSyXKBTjp85ir5zrtf7HbXmC0=";
> +
> +  overrideModAttrs = old: {
> +    # https://gitlab.com/cznic/libc/-/merge_requests/10

I'm not very sure. But it seems to come from https://github.com/NixOS/nixpkgs/pull/242721. 

It seems like a patch for vendoring .
