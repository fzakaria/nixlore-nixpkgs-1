From: "peterparser" <peterparser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwok/kwokctl: init at
Date: Tue, 09 Apr 2024 09:10:55 +0000
Message-ID: <296188.rc1557278760@nixpkgs.nixlore.dev>
In-Reply-To: <296188.rc1526550875@nixpkgs.nixlore.dev>
References: <296188@nixpkgs.nixlore.dev> <296188.rc1526550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296188#discussion_r1557278760
X-GitHub-Login: peterparser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kwok/default.nix b/pkgs/development/tools/kwok/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  subPackages = [ "cmd/kwok" "cmd/kwokctl" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  doCheck = false;

Sorry, that is just for removing debug symbols from the binary. If it's not needed I will take it out.
