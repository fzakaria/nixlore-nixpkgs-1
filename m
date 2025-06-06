From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Fri, 06 Jun 2025 08:14:45 +0000
Message-ID: <413765.rc2131735003@nixpkgs.nixlore.dev>
In-Reply-To: <413765.rc2131702234@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev> <413765.rc2131702234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#discussion_r2131735003
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio-plugins/package.nix b/pkgs/by-name/sq/sqlitestudio-plugins/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Official plugins for SQLiteStudio, a free, open source, multi-platform SQLite database manager";
> +    homepage = "https://sqlitestudio.pl/";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.linux;
> +    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
> +    maintainers = with lib.maintainers; [ asterismono ];
> +  };

> ```
> This program is free software: you can redistribute it and/or modify
> it under the terms of the GNU General Public License as published by
> the Free Software Foundation, either version 3 of the License, or
> (at your option) any later version.
> ```

It's under "How to Apply These Terms to Your New Programs" and is just a suggestion for authors. The upstream specified the version explicitly.
