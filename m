From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactionmenu: init at 3.1.7
Date: Wed, 23 Apr 2025 11:48:44 +0000
Message-ID: <397413.rc2055874912@nixpkgs.nixlore.dev>
In-Reply-To: <397413.patch.94ab289a6eb3@nixpkgs.nixlore.dev>
References: <397413@nixpkgs.nixlore.dev> <397413.patch.94ab289a6eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397413#discussion_r2055874912
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reactionmenu/default.nix b/pkgs/development/python-modules/reactionmenu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    discordpy
> +  ];
> +
> +  meta = {
> +    description = "A library to create a discord.py 2.0+ paginator. Supports pagination with buttons, reactions, and category selection using selects.";

Please see the [guidelines for `meta.description`](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes). For a longer description you can use the `longDescription` field, but that one is optional. You could change it to something like this:

```suggestion
    description = "Library to create a discord.py 2.0+ paginator";
    longDescription = ''
      A Python library to create a discord.py 2.0+ paginator (reaction menu/buttons menu).
      Supports pagination with buttons, reactions, and category selection using selects.
    '';
```
