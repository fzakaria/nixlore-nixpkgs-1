From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.melange: init at 4.0.1-52 + 4.0.0-51 + 4.0.0-414
Date: Thu, 28 Nov 2024 19:08:10 +0000
Message-ID: <359923.rc1862611172@nixpkgs.nixlore.dev>
In-Reply-To: <359923.rc1862606808@nixpkgs.nixlore.dev>
References: <359923@nixpkgs.nixlore.dev> <359923.rc1862606808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359923#discussion_r1862611172
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
> @@ -0,0 +1,65 @@
> +{

Note that there is also a kind-of naming conflict with the existing "pkgs.melange" package (completely unrelated project), which is not an actual conflict as this one goes to "pkgs.ocamlPackages.melange". Hence, `pkgs/by-name/me/melange/` already exists.
