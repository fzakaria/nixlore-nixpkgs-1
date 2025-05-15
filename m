From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coulomb: init at 0.6.1
Date: Thu, 15 May 2025 04:02:48 +0000
Message-ID: <406870.rc2090190595@nixpkgs.nixlore.dev>
In-Reply-To: <406870.patch.690123f7bcc5@nixpkgs.nixlore.dev>
References: <406870@nixpkgs.nixlore.dev> <406870.patch.690123f7bcc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406870#discussion_r2090190595
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coulomb/package.nix b/pkgs/by-name/co/coulomb/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    data = ./deps.json;
> +  };
> +
> +  gradleFlags = [ "-Dfile.encoding=utf-8" ];
> +
> +  doCheck = true;
> +
> +  patchPhase = ''

Move this just after src, use postPatch
