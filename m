From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.57.0 -> 1.58.0
Date: Mon, 10 Feb 2025 15:11:33 +0000
Message-ID: <379812.rc1949285630@nixpkgs.nixlore.dev>
In-Reply-To: <379812.patch.45f3a21fe2a3@nixpkgs.nixlore.dev>
References: <379812@nixpkgs.nixlore.dev> <379812.patch.45f3a21fe2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379812#discussion_r1949285630
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -8,16 +8,17 @@
>    pnpm_9,
>    typescript,
>    versionCheckHook,
> +  stdenv,

Last nit, `stdenv` should always be at the top, right after `lib`.
