From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlr-layout-ui: init at 1.4.7
Date: Sun, 07 Apr 2024 07:38:32 +0000
Message-ID: <301557.rc1554837179@nixpkgs.nixlore.dev>
In-Reply-To: <301557.patch.00090a642949@nixpkgs.nixlore.dev>
References: <301557@nixpkgs.nixlore.dev> <301557.patch.00090a642949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301557#discussion_r1554837179
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple GUI to setup the screens layout on wlroots based systems.";
> +    homepage = "https://github.com/fdev31/wlr-layout-ui/";
> +    changelog = "https://github.com/fdev31/wlr-layout-ui/releases/tag/${src.rev}";
> +    maintainers = with maintainers; [ bnlrnz ];
> +    license = licenses.unfree;

I'd suggest you open an issue and ask the author which license they tend to use. L
