From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardrop: init at 1.2.1
Date: Tue, 05 Nov 2024 18:06:24 +0000
Message-ID: <350713.rc1829800693@nixpkgs.nixlore.dev>
In-Reply-To: <350713.patch.a0310cbae382@nixpkgs.nixlore.dev>
References: <350713@nixpkgs.nixlore.dev> <350713.patch.a0310cbae382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350713#discussion_r1829800693
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Open-source, cross-platform mod manager for the game Stardew Valley";
> +    homepage = "https://github.com/Floogen/Stardrop";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ jh-devv ];

You also need to add yourself to `maintainer-list.nix`.
