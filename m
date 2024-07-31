From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.guillotine: package manually
Date: Wed, 31 Jul 2024 04:31:23 +0000
Message-ID: <322835.rc1697882891@nixpkgs.nixlore.dev>
In-Reply-To: <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev> <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835#discussion_r1697882891
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A gnome extension designed for efficiently carrying out executions of commands from a customizable menu";
> +    homepage = "https://gitlab.com/ente76/guillotine/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ husky ];
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
