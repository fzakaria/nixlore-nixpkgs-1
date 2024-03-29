From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: split router into a separate file and remove `with lib;` antipattern
Date: Fri, 29 Mar 2024 00:16:00 +0000
Message-ID: <296500.rc1543879851@nixpkgs.nixlore.dev>
In-Reply-To: <296500.patch.080c08d3c1d6@nixpkgs.nixlore.dev>
References: <296500@nixpkgs.nixlore.dev> <296500.patch.080c08d3c1d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296500#discussion_r1543879851
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/router.nix b/nixos/tests/networking/router.nix
> @@ -0,0 +1,82 @@
> +{ networkd }: {config, pkgs, ... }:

```suggestion
{ networkd }: { config, pkgs, ... }:
```

inconsistent whitespace :V
