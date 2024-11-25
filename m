From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer-pematon: init at 4.12
Date: Mon, 25 Nov 2024 04:52:45 +0000
Message-ID: <358530.rc1855798144@nixpkgs.nixlore.dev>
In-Reply-To: <358530.rc1855414879@nixpkgs.nixlore.dev>
References: <358530@nixpkgs.nixlore.dev> <358530.rc1855414879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358530#discussion_r1855798144
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adminer-pematon/index.php b/pkgs/by-name/ad/adminer-pematon/index.php
> @@ -0,0 +1,35 @@
> +<?php
> +
> +namespace nixos {

Done, thanks, tested and it works.

One thing I might add though, do you know perhaps a way to override to use [adminer-theme](https://github.com/pematon/adminer-theme)?

I am currently [removing the index.php](https://github.com/JohnRTitor/nix-conf/blob/57e2dd255de05a6f538d27352c9110693a83372e/pkgs/adminer-pematon-with-adminer-theme/default.nix#L26-L27) provided by this package, and adding an index.php with [modifications for adminer theme](https://github.com/JohnRTitor/nix-conf/blob/57e2dd255de05a6f538d27352c9110693a83372e/pkgs/adminer-pematon-with-adminer-theme/index.php#L25-L32).
