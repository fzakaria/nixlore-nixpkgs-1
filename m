From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Mon, 06 May 2024 12:47:56 +0000
Message-ID: <309130.rc1590968573@nixpkgs.nixlore.dev>
In-Reply-To: <309130.r2040703275@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev> <309130.r2040703275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1590968573
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +  desktopItem = makeDesktopItem {
> +    name = finalAttrs.pname;
> +    exec = finalAttrs.pname;
> +    icon = finalAttrs.pname;
> +    desktopName = "Ideamaker";
> +    comment = "ideaMaker - www.raise3d.com";
> +    categories = [ "Qt" "Utility" "3DGraphics" "Viewer" "Engineering" ];

```suggestion
    categories = [
      "Qt"
      "Utility"
      "3DGraphics"
      "Viewer"
      "Engineering"
    ];
```
