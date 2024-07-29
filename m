From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 8.4.2 -> 8.13.1
Date: Mon, 29 Jul 2024 06:09:55 +0000
Message-ID: <330789.rc1694623422@nixpkgs.nixlore.dev>
In-Reply-To: <330789.patch.3dd0bf16db0e@nixpkgs.nixlore.dev>
References: <330789@nixpkgs.nixlore.dev> <330789.patch.3dd0bf16db0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330789#discussion_r1694623422
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
> @@ -56,10 +56,10 @@ in
> [...]
>        mkdir $out/share/applications
>        cp share/applnk/player/xdg/*.desktop $out/share/applications/
> -      cp share/applnk/client/xdg-mime/*.desktop $out/share/applications/
> +      cp share/applnk/runner/xdg-mime/*.desktop $out/share/applications/
>  
>        mkdir -p $out/share/mime/packages
> -      cp share/applnk/client/xdg-mime/*.xml $out/share/mime/packages/
> +      cp share/applnk/runner/xdg-mime/*.xml $out/share/mime/packages/

Seems like some renaming? `share/applnk/client/` no longer exists.
