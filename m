From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Thu, 14 Mar 2024 16:22:47 +0000
Message-ID: <295279.rc1525164488@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1525164488
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,109 @@
> [...]
> +  > Note:
> +  >
> +  > `/nixos/lib/eval-config.nix` takes care to evaluate a NixOS-configuration.
> +
> +  ```nix
> +  let
> +    eval = import (pkgs.path + "/nixos/lib/eval-config.nix") {
> +      # Overriden explizitly here, this would include all modules from NixOS otherwise.

```suggestion
      # Overriden explicitly here, this would include all modules from NixOS otherwise.
```
