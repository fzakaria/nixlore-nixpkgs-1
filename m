From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Mon, 28 Oct 2024 15:19:15 +0000
Message-ID: <319403.rc1819262713@nixpkgs.nixlore.dev>
In-Reply-To: <319403.patch.534c3e67c1f8@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev> <319403.patch.534c3e67c1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#discussion_r1819262713
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +        name = "VOICEVOX Core Library Terms of Use";
> +        url = "https://github.com/VOICEVOX/voicevox_resource/blob/main/core/README.md";
> +        free = false;
> +        redistributable = true;
> +      })
> +    ];
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.attrNames platformInfoTable;

missing `sourceProvenance`
