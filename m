From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.2.7
Date: Thu, 20 Jun 2024 15:17:44 +0000
Message-ID: <321249.rc1647754176@nixpkgs.nixlore.dev>
In-Reply-To: <321249.patch.5087994d6d33@nixpkgs.nixlore.dev>
References: <321249@nixpkgs.nixlore.dev> <321249.patch.5087994d6d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321249#discussion_r1647754176
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description = "Awatcher is a window activity and idle watcher for ActivityWatcher with an optional tray and UI for statistics.";
> +    homepage = "https://github.com/2e3s/awatcher";
> +    changelog = "https://github.com/2e3s/awatcher/releases/tag/${version}";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ tsandrini ];
> +    platforms = platforms.linux;
> +    mainProgram = pname;

```suggestion
    mainProgram = "awatcher";
```
