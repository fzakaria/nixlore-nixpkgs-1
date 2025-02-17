From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.jasmin: init at 2024.07.2
Date: Mon, 17 Feb 2025 15:55:56 +0000
Message-ID: <382064.rc1958459946@nixpkgs.nixlore.dev>
In-Reply-To: <382064.patch.ab2c7b30fafd@nixpkgs.nixlore.dev>
References: <382064@nixpkgs.nixlore.dev> <382064.patch.ab2c7b30fafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382064#discussion_r1958459946
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -88,6 +88,7 @@ let
>        ITree = callPackage ../development/coq-modules/ITree { };
>        itree-io = callPackage ../development/coq-modules/itree-io { };
>        json = callPackage ../development/coq-modules/json {};
> +      jasmin = callPackage ../development/coq-modules/jasmin {};

```suggestion
      jasmin = callPackage ../development/coq-modules/jasmin {};
      json = callPackage ../development/coq-modules/json {};
```
