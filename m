From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: init at 27-rc2
Date: Sat, 13 Apr 2024 13:22:18 +0000
Message-ID: <303750.rc1564027209@nixpkgs.nixlore.dev>
In-Reply-To: <303750.rc1563937587@nixpkgs.nixlore.dev>
References: <303750@nixpkgs.nixlore.dev> <303750.rc1563937587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303750#discussion_r1564027209
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/27-rc2.nix b/pkgs/development/interpreters/erlang/27-rc2.nix
> @@ -0,0 +1,7 @@
> +{ mkDerivation }:
> +
> +mkDerivation {
> +  version = "27.0-rc2";
> +  sha256 = "sha256-o+uqQMlrh7wJQbiecMnn3/tv6nqSJh7unOj0A95mMb0=";

We could change https://github.com/NixOS/nixpkgs/blob/ee64a5f3ea5ea4c4ef7820a9bda41c16cd1c9ae4/pkgs/development/interpreters/erlang/generic-builder.nix#L36

To use `hash` instead of `sha256` and then update all of the 27-rc2.nix-like files.

I probably shouldn't do that in this PR though?
