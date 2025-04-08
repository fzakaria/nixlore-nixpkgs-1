From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ggh: init at 0.1.4
Date: Tue, 08 Apr 2025 22:59:07 +0000
Message-ID: <397074.rc2034142303@nixpkgs.nixlore.dev>
In-Reply-To: <397074.patch.6b8731509e7d@nixpkgs.nixlore.dev>
References: <397074@nixpkgs.nixlore.dev> <397074.patch.6b8731509e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397074#discussion_r2034142303
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/ggh/package.nix b/pkgs/by-name/gg/ggh/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Recall your SSH sessions (also search your SSH config file)";
> +    homepage = "https://github.com/byawitz/ggh";
> +    changelog = "https://github.com/byawitz/ggh/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/byawitz/ggh/releases/tag/v${finalAttrs.version}";
```
see #367739
