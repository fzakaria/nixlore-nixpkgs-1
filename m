From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-wallpapers: init at 0-unstable-2024-09-27
Date: Thu, 17 Oct 2024 20:52:40 +0000
Message-ID: <348146.rc1805420304@nixpkgs.nixlore.dev>
In-Reply-To: <348146.rc1803894544@nixpkgs.nixlore.dev>
References: <348146@nixpkgs.nixlore.dev> <348146.rc1803894544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348146#discussion_r1805420304
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "cosmic-wallpapers";
> +    rev = "refs/tags/epoch-${finalAttrs.version}";
> +    hash = "sha256-t98ZDmazsPxXNXI4cNDkIo61/eKQaJg9lZa4CsfX00g=";
> +  };
> +
> +  makeFlags = [ "prefix=${placeholder "out"}" ];
> +
> +  passthru.updateScript = nix-update-script { };

I'll just rewrite it then.
