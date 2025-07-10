From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] maplestory-cursor: init at 1.0.0
Date: Thu, 10 Jul 2025 00:43:43 +0000
Message-ID: <423912.rc2196263529@nixpkgs.nixlore.dev>
In-Reply-To: <423912.r3003495428@nixpkgs.nixlore.dev>
References: <423912@nixpkgs.nixlore.dev> <423912.r3003495428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423912#discussion_r2196263529
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplestory-cursor/package.nix b/pkgs/by-name/ma/maplestory-cursor/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    description = "Maplestory Cursor";
> +    homepage = "https://github.com/Liam-Weitzel/maplestory-cursor";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [
> +      liam-w
> +    ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Maplestory Cursor";
    homepage = "https://github.com/Liam-Weitzel/maplestory-cursor";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ liam-w ];
    platforms = lib.platforms.linux;
  };
```
