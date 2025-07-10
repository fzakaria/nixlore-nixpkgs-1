From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-manager-tui: init at 1.1.0
Date: Thu, 10 Jul 2025 09:59:20 +0000
Message-ID: <423993.rc2197197254@nixpkgs.nixlore.dev>
In-Reply-To: <423993.patch.9490dc0ac1cb@nixpkgs.nixlore.dev>
References: <423993@nixpkgs.nixlore.dev> <423993.patch.9490dc0ac1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423993#discussion_r2197197254
X-GitHub-Login: acid-bong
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

Why are build checks disabled? It must be documented
