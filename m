From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moshi: init at 0.2.3
Date: Mon, 14 Apr 2025 17:04:03 +0000
Message-ID: <343021.rc2042564329@nixpkgs.nixlore.dev>
In-Reply-To: <343021.patch.7aca0792f4f0@nixpkgs.nixlore.dev>
References: <343021@nixpkgs.nixlore.dev> <343021.patch.7aca0792f4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343021#discussion_r2042564329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moshi/package.nix b/pkgs/by-name/mo/moshi/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    repo = "moshi";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-tQQTMwvJauzF24S1N2m2slZAHZvklCkPOTrhLvlsNVg=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/rust";
> +
> +  # Upstream does not track their Cargo.lock

Maybe we can ask them politely
