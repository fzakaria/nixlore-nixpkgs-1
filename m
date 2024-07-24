From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox: 3.40 -> 3.41
Date: Wed, 24 Jul 2024 12:27:05 +0000
Message-ID: <329618.rc1689697996@nixpkgs.nixlore.dev>
In-Reply-To: <329618.patch.3b1674a4110a@nixpkgs.nixlore.dev>
References: <329618@nixpkgs.nixlore.dev> <329618.patch.3b1674a4110a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329618#discussion_r1689697996
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
> @@ -65,7 +65,7 @@ symlinkJoin {
>      description = "Graphical configuration utility for RouterOS-based devices";
>      homepage = "https://mikrotik.com";
>      downloadPage = "https://mikrotik.com/download";
> -    changelog = "https://wiki.mikrotik.com/wiki/Winbox_changelog";
> +    changelog = "https://upgrade.mikrotik.com/routeros/winbox/${version}/CHANGELOG";

I prefer the old and simple HTML link, this new link forces the browser to download a file.
