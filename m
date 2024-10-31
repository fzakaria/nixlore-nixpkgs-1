From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Thu, 31 Oct 2024 08:17:41 +0000
Message-ID: <350966.rc1824054826@nixpkgs.nixlore.dev>
In-Reply-To: <350966.patch.88c6a3f68090@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev> <350966.patch.88c6a3f68090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#discussion_r1824054826
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    webkitgtk_4_0
> +    glib-networking
> +  ];
> +
> +  meta = {
> +    description = "Minecraft client application made using svelte + tauri";
> +    homepage = "https://norisk.gg";
> +    license = lib.licenses.gpl3Only;

While the launcher is open source and code implies support of multiple mod loaders, I believe it's going to *always* inject some kind of proprietary mod into modpacks, shouldn't this be somehow added in meta?
