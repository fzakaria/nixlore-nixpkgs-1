From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardrop: init at 1.2.1
Date: Fri, 15 Nov 2024 15:32:10 +0000
Message-ID: <350713.rc1844037807@nixpkgs.nixlore.dev>
In-Reply-To: <350713.rc1829800693@nixpkgs.nixlore.dev>
References: <350713@nixpkgs.nixlore.dev> <350713.rc1829800693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350713#discussion_r1844037807
X-GitHub-Login: sofiedotcafe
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

Ah, #350710 has this
