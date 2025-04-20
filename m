From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redu: init at 0.2.12
Date: Sun, 20 Apr 2025 12:39:23 +0000
Message-ID: <400198.rc2051715044@nixpkgs.nixlore.dev>
In-Reply-To: <400198.rc2051634569@nixpkgs.nixlore.dev>
References: <400198@nixpkgs.nixlore.dev> <400198.rc2051634569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400198#discussion_r2051715044
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redu/package.nix b/pkgs/by-name/re/redu/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-3DcBTpog5tWv2qdmhOlDLHFY77Cug6mCpDQEAtViw74=";
> +  };
> +
> +  cargoHash = "sha256-Rp8y2tBnpzBVEoLP4fTMulIJpu1j2TpJNh5M9kjnuEo=";
> +
> +  env.RUSTC_BOOTSTRAP = 1;
> +

Oh didn't know this was a thing now, nice
