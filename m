From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Sun, 10 Aug 2025 09:40:29 +0000
Message-ID: <399266.rc2265203656@nixpkgs.nixlore.dev>
In-Reply-To: <399266.rc2222272572@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.rc2222272572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2265203656
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  python3,
> +  stdenv,
> +  yarnBuildHook,
> +  yarnConfigHook,
> +  yarnInstallHook,
> +}:
> +
> +stdenv.mkDerivation rec {

Is there actually a consensus on this? https://github.com/NixOS/nixpkgs/issues/315337

I'll probably just leave this as-is.
