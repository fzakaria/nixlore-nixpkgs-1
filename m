From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Sun, 20 Apr 2025 16:42:51 +0000
Message-ID: <400104.rc2051763025@nixpkgs.nixlore.dev>
In-Reply-To: <400104.rc2051762180@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev> <400104.rc2051762180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#discussion_r2051763025
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -6,7 +6,7 @@
>    installShellFiles,
>    nixosTests,
>    externalPlugins ? [ ],
> -  vendorHash ? "sha256-mp+0/DQTNsgAZTnLqcQq1HVLAfKr5vUGYSZlIvM7KpE=",
> +  vendorHash ? "sha256-i4eQ7LwkLTfFxRUlZ68qdtqrj2k+aWNQevyhU4Iv2lw=",

No idea. This is how it was. Can we please just merge the version update and handle any cleanup separately? This is getting thoroughly into no good deed goes unpunished territory.
