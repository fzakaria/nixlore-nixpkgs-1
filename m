From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprls: init at 0.2.0
Date: Thu, 04 Jul 2024 07:49:11 +0000
Message-ID: <323392.rc1665285437@nixpkgs.nixlore.dev>
In-Reply-To: <323392.patch.84503818c60c@nixpkgs.nixlore.dev>
References: <323392@nixpkgs.nixlore.dev> <323392.patch.84503818c60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323392#discussion_r1665285437
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprls/package.nix b/pkgs/by-name/hy/hyprls/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "LSP server for Hyprland's configuration language";
> +    homepage = "https://en.ewen.works/hyprls";
> +    changelog = "https://github.com/hyprland-community/hyprls/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ arthsmn ];

```suggestion
    maintainers = with lib.maintainers; [ arthsmn ];
    mainProgram = "hyprls";
```
