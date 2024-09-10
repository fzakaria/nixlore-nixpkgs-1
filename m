From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlitestudio: init at 3.4.4
Date: Tue, 10 Sep 2024 10:12:53 +0000
Message-ID: <336505.rc1751672338@nixpkgs.nixlore.dev>
In-Reply-To: <336505.patch.f92d7e0351d7@nixpkgs.nixlore.dev>
References: <336505@nixpkgs.nixlore.dev> <336505.patch.f92d7e0351d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336505#discussion_r1751672338
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      python3
> +    ];
> +
> +  qmakeFlags = [ "../../SQLiteStudio3" ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;

same here
