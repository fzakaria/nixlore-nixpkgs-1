From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.melange: init at 4.0.1-52 + 4.0.0-51 + 4.0.0-414
Date: Thu, 28 Nov 2024 19:15:04 +0000
Message-ID: <359923.rc1862615777@nixpkgs.nixlore.dev>
In-Reply-To: <359923.rc1862606808@nixpkgs.nixlore.dev>
References: <359923@nixpkgs.nixlore.dev> <359923.rc1862606808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359923#discussion_r1862615777
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
> @@ -0,0 +1,65 @@
> +{

Thinking more of this, should I rename this package to "melange-re", i.e. move it to `pkgs/by-name/me/melange-re`?

If so, would it be okay to still be named `ocamlPackages.melange` in the Nix code, or should it be renamed to `ocamlPackages.melange-re` as well?
