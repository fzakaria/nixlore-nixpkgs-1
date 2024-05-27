From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftpgo: mark as unfreeRedistributable
Date: Mon, 27 May 2024 18:23:44 +0000
Message-ID: <315159.rc1616313576@nixpkgs.nixlore.dev>
In-Reply-To: <315159.patch.94ddddda61a7@nixpkgs.nixlore.dev>
References: <315159@nixpkgs.nixlore.dev> <315159.patch.94ddddda61a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315159#discussion_r1616313576
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sftpgo/default.nix b/pkgs/servers/sftpgo/default.nix
> @@ -58,7 +58,7 @@ buildGoModule rec {
>        local filesystem, encrypted local filesystem, S3 (compatible) Object Storage,
>        Google Cloud Storage, Azure Blob Storage, SFTP.
>      '';
> -    license = licenses.agpl3Only;
> +    license = licenses.unfree; # Software is AGPLv3, web UI is unfree

Note to reviewers: This might need to be `unfreeRedistributable`. I may be many things, but am not a lawyer.
