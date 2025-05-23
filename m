From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.wl-clipboard: init at 0-unstable-2025-05-22
Date: Fri, 23 May 2025 18:59:57 +0000
Message-ID: <410211.rc2105253177@nixpkgs.nixlore.dev>
In-Reply-To: <410211.rc2105244348@nixpkgs.nixlore.dev>
References: <410211@nixpkgs.nixlore.dev> <410211.rc2105244348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410211#discussion_r2105253177
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Wayland implementation of a simple system clipboard for yazi file manager";
> +    homepage = "https://github.com/grappas/wl-clipboard.yazi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ felipe-9 ];
> +  };

good to know thanks
