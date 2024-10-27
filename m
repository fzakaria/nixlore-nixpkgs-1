From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lora: init at v3.005
Date: Sun, 27 Oct 2024 22:51:18 +0000
Message-ID: <350536.rc1818200301@nixpkgs.nixlore.dev>
In-Reply-To: <350536.patch.ffdf1ac76d44@nixpkgs.nixlore.dev>
References: <350536@nixpkgs.nixlore.dev> <350536.patch.ffdf1ac76d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350536#discussion_r1818200301
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = with lib; {
> +    description = "Lora is a well-balanced contemporary serif with roots in calligraphy";
> +    homepage = "https://github.com/cyrealtype/lora";
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ofalvai ];
> +  };
> +}

```suggestion
})
```
- #315337
- https://nix.dev/guides/best-practices#recursive-attribute-set-rec
