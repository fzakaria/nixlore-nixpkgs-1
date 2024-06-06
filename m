From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Thu, 06 Jun 2024 22:50:35 +0000
Message-ID: <317309.rc1630361490@nixpkgs.nixlore.dev>
In-Reply-To: <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1630361490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  desktopItem = makeDesktopItem {
> +    desktopName = "Youtube Music Desktop App";
> +    exec = finalAttrs.pname;
> +    icon = finalAttrs.pname;
> +    name = finalAttrs.pname;

```suggestion
    exec = "ytmdesktop";
    icon = "ytmdesktop";
    name = "ytmdesktop";
```
