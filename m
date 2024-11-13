From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fmt_8: drop
Date: Wed, 13 Nov 2024 11:59:40 +0000
Message-ID: <355554.rc1840132531@nixpkgs.nixlore.dev>
In-Reply-To: <355554.rc1839412149@nixpkgs.nixlore.dev>
References: <355554@nixpkgs.nixlore.dev> <355554.rc1839412149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355554#discussion_r1840132531
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/edencommon/default.nix b/pkgs/development/libraries/edencommon/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      glog
>      folly
> -    fmt_8
> +    fmt_9

Right. I’m making stuff just get propagated on my update branch.
