From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.test.sanity: add pkgsCross.alpha-unknown-linux-gnu.stdenv
Date: Thu, 18 Jan 2024 09:54:23 +0000
Message-ID: <281726.rc1457196167@nixpkgs.nixlore.dev>
In-Reply-To: <281726.patch.b1671b2ef365@nixpkgs.nixlore.dev>
References: <281726@nixpkgs.nixlore.dev> <281726.patch.b1671b2ef365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281726#discussion_r1457196167
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -25,6 +25,7 @@ let
>      "javascript-ghcjs"
>  
>      # Linux
> +    "alpha-linux"
>      "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"

Can you keep this wrapped?
