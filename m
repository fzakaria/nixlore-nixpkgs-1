From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 01:31:25 +0000
Message-ID: <261745.rc1362984813@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1362968808@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1362968808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1362984813
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,72 @@
> [...]
> +    enable = lib.mkEnableOption (lib.mdDoc "TorrentStream daemon");
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      example = lib.literalExpression "pkgs.torrentstream";
> +      description = lib.mdDoc ''
> +        TorrentStream package to use.
> +      '';
> +    };

done
