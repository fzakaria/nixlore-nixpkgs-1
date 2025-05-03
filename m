From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxscout: init at 0.8.2
Date: Sat, 03 May 2025 23:15:04 +0000
Message-ID: <403921.rc2072482090@nixpkgs.nixlore.dev>
In-Reply-To: <403921.patch.a881f6683f10@nixpkgs.nixlore.dev>
References: <403921@nixpkgs.nixlore.dev> <403921.patch.a881f6683f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403921#discussion_r2072482090
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "Tool to perform JavaScript analysis for security researchers";
> +    homepage = "https://github.com/francisconeves97/jxscout";
> +    changelog = "https://github.com/francisconeves97/jxscout/releases/tag/${src.tag}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ fab ];
> +    mainProgram = "jxscout";

```suggestion
    mainProgram = "jxscout";
    platforms = lib.platforms.all;
```
