From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 11:04:40 +0000
Message-ID: <404187.rc2493996483@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.651995563844@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.651995563844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2493996483
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,59 +1,166 @@
> [...]
> +        comment = "Free and open source manga reader";
> +        exec = meta.mainProgram;
> +        terminal = false;
> +        icon = pname;
> +        startupWMClass = pname;
> +        categories = [ "Utility" ];
> +        # suwayomi-server currently doesn't
> +        # support the tachiyomi scheme :(

What do you mean in this comment?
