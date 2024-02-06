From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Tue, 06 Feb 2024 20:45:25 +0000
Message-ID: <285652.rc1480518411@nixpkgs.nixlore.dev>
In-Reply-To: <285652.patch.16d31d346c8d@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.patch.16d31d346c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1480518411
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/capnp/default.nix b/pkgs/development/ocaml-modules/capnp/default.nix
> @@ -0,0 +1,56 @@
> +{ lib
> +, buildDunePackage
> +, fetchFromGitHub
> +, base_quickcheck

```suggestion
, base_quickcheck ? null
```

Technical detail to fix evaluation.
