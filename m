From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutosvg: init at 0.0.7
Date: Mon, 26 May 2025 09:19:49 +0000
Message-ID: <410666.rc2106915632@nixpkgs.nixlore.dev>
In-Reply-To: <410666.patch.f4af63c9866a@nixpkgs.nixlore.dev>
References: <410666@nixpkgs.nixlore.dev> <410666.patch.f4af63c9866a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410666#discussion_r2106915632
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  validatePkgConfig,
> +  testers,
> +  cmake,
> +  ninja,
> +  plutovg,
> +  enableShared ? !stdenv.hostPlatform.isStatic,

Does it make sense to disable this when not in stdenv static? If not we can remove this
