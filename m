From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: 3.4.1 -> 4.0.6, refactor
Date: Wed, 29 May 2024 15:51:45 +0000
Message-ID: <315651.rc1619127420@nixpkgs.nixlore.dev>
In-Reply-To: <315651.patch.f1e5059633bf@nixpkgs.nixlore.dev>
References: <315651@nixpkgs.nixlore.dev> <315651.patch.f1e5059633bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315651#discussion_r1619127420
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textpieces/package.nix b/pkgs/by-name/te/textpieces/package.nix
> @@ -1,86 +1,67 @@
> [...]
> -    pythonEnv
> -    vala
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
>      blueprint-compiler
>      wrapGAppsHook4
>      appstream-glib

This is [no longer used](https://gitlab.com/liferooter/textpieces/-/commit/6f9d3106c0449b9899376115f716a738df94bd38). We probably do not need to validate appstream data anyway.
