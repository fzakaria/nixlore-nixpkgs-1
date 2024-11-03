From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-search: init at 0.4.0
Date: Sun, 03 Nov 2024 10:20:24 +0000
Message-ID: <353323.rc1826948231@nixpkgs.nixlore.dev>
In-Reply-To: <353323.rc1826944448@nixpkgs.nixlore.dev>
References: <353323@nixpkgs.nixlore.dev> <353323.rc1826944448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353323#discussion_r1826948231
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-search/package.nix b/pkgs/by-name/ni/nix-search/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorHash = "sha256-bModWDH5Htl5rZthtk/UTw/PXT+LrgyBjsvE6hgIePY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

`nix-search` does not give version information in `--help` or any other command line args.
