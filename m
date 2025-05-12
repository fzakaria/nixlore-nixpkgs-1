From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Mon, 12 May 2025 16:10:48 +0000
Message-ID: <403381.rc2085018799@nixpkgs.nixlore.dev>
In-Reply-To: <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev> <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#discussion_r2085018799
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = {
> +    description = "Secure, distributed append-only log";
> +    homepage = "https://github.com/holepunchto/hypercore.git";
> +    license = lib.licenses.mit;
> +    teams = with lib.teams; [ ngi ];
> +    maintainers = [ lib.maintainers.goodylove ];
> +    platforms = lib.platforms.all;
> +    mainProgram = "hypercore";

Actually, this is only a library, so this shouldn't be specified

```suggestion
```
