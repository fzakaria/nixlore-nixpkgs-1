From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-v2v: add ocamlPackages.nbd to path
Date: Tue, 06 May 2025 18:58:14 +0000
Message-ID: <402529.rc2076078780@nixpkgs.nixlore.dev>
In-Reply-To: <402529.patch.58b3526d98dd@nixpkgs.nixlore.dev>
References: <402529@nixpkgs.nixlore.dev> <402529.patch.58b3526d98dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402529#discussion_r2076078780
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>          --prefix PATH : "$out/bin:${
>            lib.makeBinPath [
>              nbdkit
> +            ocamlPackages.nbd

is there a reason to use `ocamlPackages.nbd` over `libnbd` not familiar with the packages.
