From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changeme: init at 1.2.3
Date: Thu, 18 Jul 2024 09:20:26 +0000
Message-ID: <325188.rc1682507514@nixpkgs.nixlore.dev>
In-Reply-To: <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
References: <325188@nixpkgs.nixlore.dev> <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325188#discussion_r1682507514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changeme/package.nix b/pkgs/by-name/ch/changeme/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  meta = {
> +    description = "A default credential scanner";
> +    homepage = "https://github.com/ztgrace/changeme";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ tochiaha ];
> +    mainProgram = "changeme";
> +    platforms = lib.platforms.all;

```suggestion
```
defaults to unix here already
