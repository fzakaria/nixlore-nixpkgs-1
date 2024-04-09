From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlr-layout-ui: init at 1.4.7
Date: Tue, 09 Apr 2024 18:14:54 +0000
Message-ID: <301557.rc1558107196@nixpkgs.nixlore.dev>
In-Reply-To: <301557.rc1554837179@nixpkgs.nixlore.dev>
References: <301557@nixpkgs.nixlore.dev> <301557.rc1554837179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301557#discussion_r1558107196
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

Also ask the author. If the number of contributors is limited, they can decide how to distribute legacy code (without violating the licenses of others).
