From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Thu, 19 Dec 2024 18:31:20 +0000
Message-ID: <365493.rc1892969918@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1886161268@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1886161268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1892969918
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

Removed you from the `ci/OWNERS` file and the package maintainers list. I'll keep @samrose in the meanwhile.
