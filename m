From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apftool-rs: init at 0-unstable-2024-01-05
Date: Wed, 18 Dec 2024 18:23:31 +0000
Message-ID: <354398.rc1890663333@nixpkgs.nixlore.dev>
In-Reply-To: <354398.patch.b80bab4b7dcf@nixpkgs.nixlore.dev>
References: <354398@nixpkgs.nixlore.dev> <354398.patch.b80bab4b7dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354398#discussion_r1890663333
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apftool-rs/package.nix b/pkgs/by-name/ap/apftool-rs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "apftool-rs";
> +  version = "unstable-2024-01-05";

```suggestion
  version = "0-unstable-2024-01-05";
```
`version` must always start with a digit.
