From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rip2: init at 0.9.0
Date: Wed, 06 Nov 2024 10:31:19 +0000
Message-ID: <353742.rc1830764861@nixpkgs.nixlore.dev>
In-Reply-To: <353742.patch.9aa30e6dd110@nixpkgs.nixlore.dev>
References: <353742@nixpkgs.nixlore.dev> <353742.patch.9aa30e6dd110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353742#discussion_r1830764861
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A safe and ergonomic alternative to rm";
> +    homepage = "https://github.com/MilesCranmer/rip2";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ milescranmer ];
> +    mainProgram = "rip";
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Safe and ergonomic alternative to rm";
    homepage = "https://github.com/MilesCranmer/rip2";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ milescranmer ];
    mainProgram = "rip";
    platforms = lib.platforms.all;
```
