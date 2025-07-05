From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: add `environmentFile` option
Date: Sat, 05 Jul 2025 18:54:43 +0000
Message-ID: <421759.rc2187613247@nixpkgs.nixlore.dev>
In-Reply-To: <421759@nixpkgs.nixlore.dev>
References: <421759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421759#discussion_r2187613247
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -49,6 +49,8 @@
>  
>  - New hardening flags, `strictflexarrays1` and `strictflexarrays3` were made available, corresponding to the gcc/clang options `-fstrict-flex-arrays=1` and `-fstrict-flex-arrays=3` respectively.
>  
> +- `services.monero` now includes the `environmentFile` option for adding secrets to the Monero daemon config.

Wrong place: this file is for Nixpkgs (apparently, I didn't even know there was one).
The one for NixOS is under `nixos/doc/manual/release-notes/`
