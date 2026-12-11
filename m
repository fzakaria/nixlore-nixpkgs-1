From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: modernize and fix license
Date: Fri, 11 Dec 2026 21:36:52 +0000
Message-ID: <599808.rc4894246944@nixpkgs.nixlore.dev>
In-Reply-To: <599808.patch.f8a6a218df97@nixpkgs.nixlore.dev>
References: <599808@nixpkgs.nixlore.dev> <599808.patch.f8a6a218df97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599808#discussion_r4894246944
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -140,13 +140,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      with lib.licenses;
> +      AND [
> +        epl20
> +        # These are located in the about_files directory of the source
> +        ijg
> +        lgpl21Only
> +        mpl11
> +        mpl20

Where does `mpl20` come from? Coudln't find it
