From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftpgo: mark as unfreeRedistributable
Date: Tue, 28 May 2024 08:34:26 +0000
Message-ID: <315159.rc1616823713@nixpkgs.nixlore.dev>
In-Reply-To: <315159.rc1616313576@nixpkgs.nixlore.dev>
References: <315159@nixpkgs.nixlore.dev> <315159.rc1616313576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315159#discussion_r1616823713
X-GitHub-Login: JohnRTitor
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

> is allowed for use only within the SFTPGo product and therefore cannot be used in derivative works/products without an explicit grant from the SFTPGo Team ([support@sftpgo.com](mailto:support@sftpgo.com)).

building from source, and redistributing that, does not count as "derivative", does it?
