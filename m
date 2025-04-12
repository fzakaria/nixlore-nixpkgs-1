From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactionmenu: init at 3.1.7
Date: Sat, 12 Apr 2025 00:49:51 +0000
Message-ID: <397413.rc2040467089@nixpkgs.nixlore.dev>
In-Reply-To: <397413.rc2040282910@nixpkgs.nixlore.dev>
References: <397413@nixpkgs.nixlore.dev> <397413.rc2040282910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397413#discussion_r2040467089
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reactionmenu/default.nix b/pkgs/development/python-modules/reactionmenu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dependencies = [
> +    discordpy
> +  ];
> +
> +  meta = {
> +    description = "A library to create a discord.py 2.0+ paginator. Supports pagination with buttons, reactions, and category selection using selects.";
> +    homepage = "https://github.com/Defxult/reactionmenu";
> +    changelog = "https://github.com/Defxult/reactionmenu/blob/main/CHANGELOG.md";

Thanks for catching that.
