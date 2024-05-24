From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 10:30:14 +0000
Message-ID: <314248.rc1613257502@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.5566c5f66615@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.5566c5f66615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613257502
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6855,6 +6855,17 @@ with pkgs;
>  
>      mozc = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { };
>  
> +    mozc-ut = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { dictionaries = [

Why not just make these the default value of the `dictionaries` variable in the deriv, like you've done in `merge-ut-dictionaries`?
