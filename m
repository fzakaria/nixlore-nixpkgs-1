From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-react: init at 0.15.0
Date: Thu, 05 Dec 2024 13:31:09 +0000
Message-ID: <361483.rc1871390321@nixpkgs.nixlore.dev>
In-Reply-To: <361483.rc1871389365@nixpkgs.nixlore.dev>
References: <361483@nixpkgs.nixlore.dev> <361483.rc1871389365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361483#discussion_r1871390321
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-react/default.nix b/pkgs/development/ocaml-modules/reason-react/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  melange,
> +  reason,
> +  reason-react-ppx,
> +}:
> +
> +buildDunePackage {
> +  pname = "reason-react";
> +  inherit (reason-react-ppx) version;

These can just be one line :)
