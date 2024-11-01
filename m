From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-todo: init at 2.0.14
Date: Fri, 01 Nov 2024 18:37:02 +0000
Message-ID: <347525.rc1826170437@nixpkgs.nixlore.dev>
In-Reply-To: <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
References: <347525@nixpkgs.nixlore.dev> <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347525#discussion_r1826170437
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  meta = {
> +    description = "Todo.txt manager";
> +    homepage = "https://github.com/ransome1/sleek";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ByteSudoer ];
> +    mainProgram = "sleek";
> +    platforms = lib.platforms.all;

```suggestion
    platforms = [ "x86_64-linux" "x86_64-darwin" ];
```
