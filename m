From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmake: 2.9.9 -> 3.0.0
Date: Thu, 19 Jun 2025 10:29:47 +0000
Message-ID: <418125.rc2156680068@nixpkgs.nixlore.dev>
In-Reply-To: <418125.rc2156666203@nixpkgs.nixlore.dev>
References: <418125@nixpkgs.nixlore.dev> <418125.rc2156666203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418125#discussion_r2156680068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmake/package.nix b/pkgs/by-name/xm/xmake/package.nix
> @@ -1,28 +1,39 @@
> [...]
> +
>    passthru = {
>      updateScript = nix-update-script { };
>    };
>  
> -  meta = with lib; {
> +  meta = {
> +    chagelog = "https://github.com/xmake-io/xmake/releases/tag/v${finalAttrs.version}";

yeah... the eval complained anyway, but good catch
