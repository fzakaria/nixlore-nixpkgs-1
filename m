From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchdog: init at 5.16
Date: Tue, 29 Oct 2024 07:29:55 +0000
Message-ID: <351037.rc1820237260@nixpkgs.nixlore.dev>
In-Reply-To: <351037.patch.bc7813e23410@nixpkgs.nixlore.dev>
References: <351037@nixpkgs.nixlore.dev> <351037.patch.bc7813e23410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351037#discussion_r1820237260
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdog/package.nix b/pkgs/by-name/wa/watchdog/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Software watchdog for Linux";
> +    homepage = "https://sourceforge.net/projects/watchdog/";
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ n8henrie ];

Missng `mainProgram`?
