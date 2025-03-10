From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass-ng: init at 0.0.22
Date: Mon, 10 Mar 2025 18:29:09 +0000
Message-ID: <352574.rc1987817845@nixpkgs.nixlore.dev>
In-Reply-To: <352574.rc1987734421@nixpkgs.nixlore.dev>
References: <352574@nixpkgs.nixlore.dev> <352574.rc1987734421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352574#discussion_r1987817845
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yopass-ng/package.nix b/pkgs/by-name/yo/yopass-ng/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = "sha256-59xKYXd7XjU/go64alrho6o/k1+VhjpP/lTIpxO+h6U=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

excellent catch - switched to nix-update-script - thx!
