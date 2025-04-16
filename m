From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Wed, 16 Apr 2025 05:34:08 +0000
Message-ID: <399064.rc2046105591@nixpkgs.nixlore.dev>
In-Reply-To: <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2046105591
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mainProgram = "usque";
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "Open-source reimplementation of the Cloudflare WARP client's MASQUE protocol";
> +    homepage = "https://github.com/Diniboy1123/usque";
> +    license = lib.licenses.mit;
> +    changelog = "https://github.com/Diniboy1123/usque/releases/tag/v${version}";
> +  };
> +}

```suggestion
})
```
