From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ls: init at 0.4.0
Date: Sun, 27 Oct 2024 15:02:39 +0000
Message-ID: <351508.rc1818119563@nixpkgs.nixlore.dev>
In-Reply-To: <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
References: <351508@nixpkgs.nixlore.dev> <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351508#discussion_r1818119563
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ls/package.nix b/pkgs/by-name/ri/rime-ls/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A language server for Rime input method engine";
> +    homepage = "https://github.com/wlh320/rime-ls";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ definfo ];
> +  };

```suggestion
  meta = {
    description = "A language server for Rime input method engine";
    homepage = "https://github.com/wlh320/rime-ls";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ definfo ];
  };
```
