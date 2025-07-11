From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-manager-tui: init at 1.1.0
Date: Fri, 11 Jul 2025 06:14:54 +0000
Message-ID: <423993.rc2199720426@nixpkgs.nixlore.dev>
In-Reply-To: <423993.rc2197197254@nixpkgs.nixlore.dev>
References: <423993@nixpkgs.nixlore.dev> <423993.rc2197197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423993#discussion_r2199720426
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-manager-tui/package.nix b/pkgs/by-name/sy/systemd-manager-tui/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${version}";
> +
> +    hash = "sha256-Vky38cetk5eOSq+J0QjQJBlspa8Yf/0V2cnzPrGmqE4=";
> +  };
> +
> +  cargoHash = "sha256-GghQGGgSyZnH6OmFY/D0dR6gBwxgqDutW9wbRheUREA=";
> +
> +  doCheck = false;

Oops, an oversight from using my local version of the package as template for the PR.
I tend to skip checks locally, especially when iterating builds until I found all necessary buildInputs.
