From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Thu, 05 Jun 2025 04:28:03 +0000
Message-ID: <400104.rc2127914289@nixpkgs.nixlore.dev>
In-Reply-To: <400104.rc2051762180@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev> <400104.rc2051762180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#discussion_r2127914289
X-GitHub-Login: jfly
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

@djds is correct: if someone specifies `externalPlugins`, they also need to specify a different `vendorHash`.
