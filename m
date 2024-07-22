From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angryoxide: init at 0.8.28
Date: Mon, 22 Jul 2024 00:33:25 +0000
Message-ID: <329021.rc1685846947@nixpkgs.nixlore.dev>
In-Reply-To: <329021.r2190436706@nixpkgs.nixlore.dev>
References: <329021@nixpkgs.nixlore.dev> <329021.r2190436706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329021#discussion_r1685846947
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/angryoxide/default.nix b/pkgs/tools/security/angryoxide/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    wayland
> +  ];
> +
> +  meta = with lib; {
> +    description = "802.11 Attack Tool";
> +    homepage = "https://github.com/Ragnt/AngryOxide/";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ fvckgrimm ];

```suggestion
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ fvckgrimm ];
```
