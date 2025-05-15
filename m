From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow: init at 3.0.0
Date: Thu, 15 May 2025 11:35:36 +0000
Message-ID: <406732.rc2090967834@nixpkgs.nixlore.dev>
In-Reply-To: <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
References: <406732@nixpkgs.nixlore.dev> <406732.patch.f94d0e7ca60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406732#discussion_r2090967834
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://mhgolkar.github.io/Arrow/";
> +    description = "Game Narrative Design Tool";
> +    license = lib.licenses.mit;
> +    mainProgram = "Arrow";
> +    maintainers = with lib.maintainers; [ miampf ];

```suggestion
    maintainers = with lib.maintainers; [ miampf ];
    platforms = lib.platforms.linux;
```
