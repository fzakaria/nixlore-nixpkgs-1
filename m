From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intentrace: init at 0.2.4
Date: Tue, 12 Nov 2024 14:17:44 +0000
Message-ID: <354843.rc1838183479@nixpkgs.nixlore.dev>
In-Reply-To: <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
References: <354843@nixpkgs.nixlore.dev> <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354843#discussion_r1838183479
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intentrace/package.nix b/pkgs/by-name/in/intentrace/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    description = "Prettified Linux syscall tracing tool (like strace)";
> +    homepage = "https://github.com/sectordistrict/intentrace";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "intentrace";
> +    maintainers = with lib.maintainers; [ cloudripper ];

I'm happy to join you in maintaining this if you'd like

```suggestion
    maintainers = with lib.maintainers; [ cloudripper jk ];
```
