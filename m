From: "peterparser" <peterparser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwok/kwokctl: init at
Date: Tue, 09 Apr 2024 09:12:32 +0000
Message-ID: <296188.rc1557281515@nixpkgs.nixlore.dev>
In-Reply-To: <296188.rc1526548574@nixpkgs.nixlore.dev>
References: <296188@nixpkgs.nixlore.dev> <296188.rc1526548574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296188#discussion_r1557281515
X-GitHub-Login: peterparser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kwok/default.nix b/pkgs/development/tools/kwok/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  vendorHash = "sha256-Wr7MZ2LLxKE84wmItEnJj8LhxMca4rooadiv4ubx/38=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  subPackages = [ "cmd/kwok" "cmd/kwokctl" ];
> +
> +  CGO_ENABLED = 0;

CGO is not needed but I am not able to find the default values of CGO_ENABLED so I set that explicitly.
