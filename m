From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Tue, 19 Mar 2024 22:00:09 +0000
Message-ID: <295374.rc1531169657@nixpkgs.nixlore.dev>
In-Reply-To: <295374.rc1531140556@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev> <295374.rc1531140556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374#discussion_r1531169657
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -166,7 +197,41 @@ rec {
>    # Note: Since 22.11 the archs of a mode switching CPU are no longer considered
>    # pairwise compatible. Mode switching implies that binaries built for A
>    # and B respectively can't be executed at the same time.
> -  isCompatible = a: b: with cpuTypes; lib.any lib.id [
> +  isCompatible = let

I'll revert. Sorry for the failure to apply feedback here.
