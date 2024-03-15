From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwok/kwokctl: init at
Date: Fri, 15 Mar 2024 16:36:34 +0000
Message-ID: <296188.rc1526548574@nixpkgs.nixlore.dev>
In-Reply-To: <296188.r1939444466@nixpkgs.nixlore.dev>
References: <296188@nixpkgs.nixlore.dev> <296188.r1939444466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296188#discussion_r1526548574
X-GitHub-Login: Aleksanaa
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

Is this necessary for the compilation?
