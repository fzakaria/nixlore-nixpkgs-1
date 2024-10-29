From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mfem: init at 4.7
Date: Tue, 29 Oct 2024 14:24:36 +0000
Message-ID: <352118.rc1820909402@nixpkgs.nixlore.dev>
In-Reply-To: <352118.patch.8b277ad5fa98@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev> <352118.patch.8b277ad5fa98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118#discussion_r1820909402
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfem/package.nix b/pkgs/by-name/mf/mfem/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mfem";
> +    repo = "mfem";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-NJI8ABsfnnzMETfyscpNX8qK72BFF9FfxsY0J48aRtg=";
> +  };
> +
> +  enableParallelBuilding = true;

`cmake` implies `enableParallelBuilding`, no need to explicitly specify.
