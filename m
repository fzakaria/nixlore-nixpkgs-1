From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: init at 27-rc2
Date: Sat, 13 Apr 2024 12:38:38 +0000
Message-ID: <303750.rc1563998661@nixpkgs.nixlore.dev>
In-Reply-To: <303750.rc1563937587@nixpkgs.nixlore.dev>
References: <303750@nixpkgs.nixlore.dev> <303750.rc1563937587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303750#discussion_r1563998661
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

I copied this style from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/erlang/26.nix

Do you have a suggestion for what else this could be? Just doing s/sha256 =/hash =/ doesn't work.
