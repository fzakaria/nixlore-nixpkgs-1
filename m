From: "eklairs" <eklairs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlock: init at 1.0.0
Date: Sat, 28 Sep 2024 15:31:02 +0000
Message-ID: <344896.rc1779655027@nixpkgs.nixlore.dev>
In-Reply-To: <344896.rc1779496647@nixpkgs.nixlore.dev>
References: <344896@nixpkgs.nixlore.dev> <344896.rc1779496647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344896#discussion_r1779655027
X-GitHub-Login: eklairs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlock/package.nix b/pkgs/by-name/tl/tlock/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-G402CigSvloF/SI9Wbcts/So1impMUH5kroxDD/KKew=";
> +
> +  excludedPackages = [
> +    "bubbletea"
> +    "scripts"
> +  ];

1. `scripts` - This folder contains bash scripts for development stuff so there is no need for it to be packaged.
