From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Tue, 13 May 2025 23:36:37 +0000
Message-ID: <406685.rc2087772113@nixpkgs.nixlore.dev>
In-Reply-To: <406685.patch.cb6df4cf6196@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev> <406685.patch.cb6df4cf6196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685#discussion_r2087772113
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/build-config.nix b/pkgs/by-name/tr/treefmt/build-config.nix
> @@ -1,30 +1,32 @@
> [...]
> +
> +/**
> +  Build a treefmt config file from structured settings.
> +
> +  # Type
> +
> +  ```
> +  Module -> Derivation

Does this take a `Module` singular? IIUC, it also can take a of modules? Should we make that clear in this type signature?
