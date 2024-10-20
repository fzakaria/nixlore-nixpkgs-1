From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Sun, 20 Oct 2024 18:39:17 +0000
Message-ID: <347284.rc1807919910@nixpkgs.nixlore.dev>
In-Reply-To: <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1807919910
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    rev = "server-v${finalAttrs.version}";
> +    hash = "sha256-HCi9WLh4IEfhgkQNUVk6IGkQfYagg805Rix78zG6xt0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs_20
> +    git

Why is git required?
In any case, I think here `gitMinimal` is enough.
