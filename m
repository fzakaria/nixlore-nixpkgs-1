From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xautocfg: init at 1.2
Date: Mon, 19 Aug 2024 18:36:19 +0000
Message-ID: <335733.rc1722199903@nixpkgs.nixlore.dev>
In-Reply-To: <335733.patch.5aeb48131e9a@nixpkgs.nixlore.dev>
References: <335733@nixpkgs.nixlore.dev> <335733.patch.5aeb48131e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335733#discussion_r1722199903
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/SFTtech/xautocfg";
> +    description = "Automatic keyboard repeat rate configuration for new keyboards";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ jceb ];
> +  };
> +}

```suggestion
})
```
