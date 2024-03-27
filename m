From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: init at 2024.001n
Date: Wed, 27 Mar 2024 18:56:49 +0000
Message-ID: <287775.rc1541844429@nixpkgs.nixlore.dev>
In-Reply-To: <287775.patch.a0cfe5691b3a@nixpkgs.nixlore.dev>
References: <287775@nixpkgs.nixlore.dev> <287775.patch.a0cfe5691b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287775#discussion_r1541844429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = meta.mainProgram;
> +      desktopName = "reMarkable Connection Utility";
> +      comment = meta.description;
> +      icon = "rcu";
> +      exec = meta.mainProgram;

Changes to meta should no trigger a rebuild
