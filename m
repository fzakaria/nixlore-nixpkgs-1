From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Mon, 04 Mar 2024 21:45:00 +0000
Message-ID: <289664.rc1511838019@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1511838019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "gitbutler";
> +      desktopName = "GitButler";
> +      genericName = "Git client";
> +      categories = [ "Development" ];
> +      comment = meta.description;

```suggestion
      comment = "Git client for simultaneous branches";
```

most DEs don't render so long comments that great
