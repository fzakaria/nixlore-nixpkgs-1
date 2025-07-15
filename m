From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-squad: init at 1.0.10
Date: Tue, 15 Jul 2025 14:46:23 +0000
Message-ID: <424155.rc2207721822@nixpkgs.nixlore.dev>
In-Reply-To: <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev> <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155#discussion_r2207721822
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tmux
> +    gh
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/claude-squad $out/bin/cs
> +  '';
> +

install shell completion, like

https://github.com/NixOS/nixpkgs/blob/7a2509e7272875448dd315aa9c59cedbb0f4945e/pkgs/servers/spicedb/zed.nix#L27-L34
