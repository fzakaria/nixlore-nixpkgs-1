From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Wed, 26 Mar 2025 21:53:58 +0000
Message-ID: <317496.rc2015050004@nixpkgs.nixlore.dev>
In-Reply-To: <317496.patch.fcaf5c3cac80@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev> <317496.patch.fcaf5c3cac80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#discussion_r2015050004
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kafka/cluster.nix b/nixos/tests/kafka/cluster.nix
> @@ -0,0 +1,197 @@
> [...]
> +        { config, ... }:
> +        {
> +          environment.systemPackages = [ pkgs.apacheKafka ];
> +          virtualisation.diskSize = 1024;
> +        };
> +    };
> +
> +    testScript = ''

```suggestion
    testScript = ''
      from pathlib import Path

```
