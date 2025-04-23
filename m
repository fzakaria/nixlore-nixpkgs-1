From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactionmenu: init at 3.1.7
Date: Wed, 23 Apr 2025 11:42:07 +0000
Message-ID: <397413.rc2055865108@nixpkgs.nixlore.dev>
In-Reply-To: <397413.patch.94ab289a6eb3@nixpkgs.nixlore.dev>
References: <397413@nixpkgs.nixlore.dev> <397413.patch.94ab289a6eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397413#discussion_r2055865108
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reactionmenu/default.nix b/pkgs/development/python-modules/reactionmenu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    discordpy
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "reactionmenu" ];

```
