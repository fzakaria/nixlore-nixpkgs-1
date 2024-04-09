From: "bnlrnz" <bnlrnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlr-layout-ui: init at 1.4.7
Date: Tue, 09 Apr 2024 18:12:17 +0000
Message-ID: <301557.rc1558104481@nixpkgs.nixlore.dev>
In-Reply-To: <301557.rc1554837179@nixpkgs.nixlore.dev>
References: <301557@nixpkgs.nixlore.dev> <301557.rc1554837179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301557#discussion_r1558104481
X-GitHub-Login: bnlrnz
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

The author added a license. Is is necessary to get a new release or can I set the license for the older release?
