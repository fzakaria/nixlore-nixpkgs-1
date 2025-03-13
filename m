From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Thu, 13 Mar 2025 08:27:57 +0000
Message-ID: <389089.rc1993009024@nixpkgs.nixlore.dev>
In-Reply-To: <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1993009024
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-zzCk6axISswfTAk7rRha5HFzIHQ0AjpAZyAWzH+Cn1s=";
> +  };
> +
> +  patches = [ ./fix-download-manager.patch ];
> +
> +  nativeBuildInputs = [
> +    clang

We usually try to keep builds working with both GCC and Clang, does this package depend on clang specifically?
