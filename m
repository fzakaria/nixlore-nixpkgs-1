From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: init at 1.0.16
Date: Mon, 10 Feb 2025 21:22:10 +0000
Message-ID: <380761.rc1949910387@nixpkgs.nixlore.dev>
In-Reply-To: <380761.rc1949789005@nixpkgs.nixlore.dev>
References: <380761@nixpkgs.nixlore.dev> <380761.rc1949789005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380761#discussion_r1949910387
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +      rustPlatform.bindgenHook
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      makeWrapper

True, I have replaced that with patchelf. Will remove.
