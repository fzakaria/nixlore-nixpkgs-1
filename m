From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: 5.9.86 -> 5.9.87
Date: Sun, 16 Mar 2025 13:24:03 +0000
Message-ID: <385737.rc1997612845@nixpkgs.nixlore.dev>
In-Reply-To: <385737.patch.391f429e96ca@nixpkgs.nixlore.dev>
References: <385737@nixpkgs.nixlore.dev> <385737.patch.391f429e96ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385737#discussion_r1997612845
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>          aarch64-linux = "https://code-industry.net/public/master-pdf-editor-${version}-qt5.arm64.tar.gz";
>        };
>        hash = selectSystem {
> -        x86_64-linux = "sha256-QBwcsEz13+EdgkKJRdmdsb6f3dt3N6WR/EEACdWbYNo=";
> +        x86_64-linux = "sha256-KDHwNq6+OOkZhzMSQNUKUqz7ojme3XidyMXhnqRuG9Y=";
>          aarch64-linux = "sha256-OTn5Z82fRMLQwVSLwoGAaj9c9SfEicyl8e1A1ICOUf0=";

hash missing
