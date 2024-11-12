From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Tue, 12 Nov 2024 12:45:16 +0000
Message-ID: <350177.rc1838041569@nixpkgs.nixlore.dev>
In-Reply-To: <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1838041569
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  stdenv,
> +  vulkan-loader,
> +  pname ? "daggerfall-unity",
> +  includeUnfree ? false,
> +}:
> +let
> +  docFiles =
> +    [

Q: What are the pros/cons of defining `docFiles` in a let-in block, vs having an overridable derivation attr and/or passthru attr?
