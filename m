From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Sun, 29 Sep 2024 15:21:20 +0000
Message-ID: <339059.rc1780069181@nixpkgs.nixlore.dev>
In-Reply-To: <339059.rc1778337617@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.rc1778337617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1780069181
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      "Authentication"
> +      "2FA"
> +    ];
> +    mimeTypes = [ "x-scheme-handler/enteauth" ];
> +    startupNotify = false;
> +  };
> +
> +  postInstall = ''

Applied the wrapper as well. Works with and without for me, on both KDE and Gnome, but if this fixes issues with other desktop environments I'm happy to keep it.
