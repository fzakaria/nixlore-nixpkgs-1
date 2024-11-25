From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: Init at 3.9.0
Date: Mon, 25 Nov 2024 20:52:15 +0000
Message-ID: <356298.rc1857331473@nixpkgs.nixlore.dev>
In-Reply-To: <356298.patch.8f6ebec4dd22@nixpkgs.nixlore.dev>
References: <356298@nixpkgs.nixlore.dev> <356298.patch.8f6ebec4dd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356298#discussion_r1857331473
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    };
> +  };
> +
> +  # MEMO: mitra v3.9.0 tests failed with cargo option, "--offline"
> +  doCheck = false;
> +
> +  RUSTFLAGS = [
> +    # MEMO: mitra use ammonia crate with unstable rustc flag

you can always set env.RUSTC_BOOTSTRAP = "1" to get all unstable features :)
