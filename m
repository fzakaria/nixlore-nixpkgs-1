From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 07 Aug 2024 19:53:08 +0000
Message-ID: <321026.rc1707784934@nixpkgs.nixlore.dev>
In-Reply-To: <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1707784934
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
> @@ -0,0 +1,42 @@
> [...]
> +      };
> +    };
> +  };
> +  "17" = {
> +    "hashes" = {
> +      "aarch64-linux" = {
> +        sha256 = "1s3ma7x22wqg10cqhdgwj0g9qk3n7bqy10dq6x1vgpljdd41v6dx";
> +        url = "https://download.oracle.com/graalvm/17/latest/graalvm-jdk-17_linux-aarch64_bin.tar.gz";

Not sure if this URL is deterministic, there is no `/archive/` version for these
