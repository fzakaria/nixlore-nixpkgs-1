From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: init at 0.7.8
Date: Sun, 08 Dec 2024 02:16:15 +0000
Message-ID: <354321.rc1874597897@nixpkgs.nixlore.dev>
In-Reply-To: <354321.patch.4b1cc9b5de39@nixpkgs.nixlore.dev>
References: <354321@nixpkgs.nixlore.dev> <354321.patch.4b1cc9b5de39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354321#discussion_r1874597897
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +        vulkan-tools
> +      ];
> +    in
> +    ''
> +      wrapProgram $out/bin/mangojuice \
> +        --prefix PATH : ${path}
> +    '';
> +

```suggestion

  passthru = {
    updateScript = nix-update-script { };
  };

```
This will also help with maintenance
