From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Mon, 16 Dec 2024 04:42:17 +0000
Message-ID: <365493.rc1886161268@nixpkgs.nixlore.dev>
In-Reply-To: <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1886161268
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -143,10 +143,13 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
>  /nixos/tests/amazon-ssm-agent.nix                 @arianvp
>  /nixos/modules/system/boot/grow-partition.nix     @arianvp
>  
> +# Monitoring
> +/nixos/modules/services/monitoring/fluent-bit.nix @samrose @fpletz
> +/nixos/tests/fluent-bit.nix                       @samrose @fpletz

@samrose @fpletz This is tentative. Will adjust if either of you aren't interested in maintaining this alongside the `fluent-bit` package.
