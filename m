From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Thu, 31 Oct 2024 08:30:07 +0000
Message-ID: <350966.rc1824069714@nixpkgs.nixlore.dev>
In-Reply-To: <350966.rc1824054826@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev> <350966.rc1824054826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#discussion_r1824069714
X-GitHub-Login: Aleksanaa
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

We don't currently have a really good way to imply this. But the argument is not in the mods, but in Minecraft itself - browsers and IDEs are also allowed to install closed source plug-ins, and we have not blocked the download channels provided in their apps to obtain them. The Minecraft launcher itself is incomplete. It requires the program ontology to form a complete program. But from another perspective, you can also think that it is complete in terms of its functionality - just launch Minecraft. So I don't think this question can be given a very good answer here.
