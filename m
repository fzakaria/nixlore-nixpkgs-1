From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Sat, 16 May 2026 11:09:52 +0000
Message-ID: <409878.rc3252713777@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3252713777
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/suitenumerique/drive";
> +    changelog = "https://github.com/suitenumerique/drive/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ soyouzpanda ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.linux;
```

Same as https://github.com/NixOS/nixpkgs/pull/520840
