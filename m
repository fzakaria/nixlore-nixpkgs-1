From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 12 Aug 2024 00:42:05 +0000
Message-ID: <324127.rc1713092913@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713092913
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +  src = "${src}/server";
> +  inherit (sources.components.server) npmDepsHash;
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    python3
> +    makeWrapper
> +    glib.dev

Is this not selected automatically? https://github.com/NixOS/nixpkgs/blob/4e7d996aa858660e3261b4834ab00415cfe9b0fe/pkgs/stdenv/generic/make-derivation.nix#L305
