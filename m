From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tail-tray: 0.2.21 -> 0.2.22
Date: Fri, 09 May 2025 06:20:47 +0000
Message-ID: <405140.rc2081009054@nixpkgs.nixlore.dev>
In-Reply-To: <405140.rc2079875280@nixpkgs.nixlore.dev>
References: <405140@nixpkgs.nixlore.dev> <405140.rc2079875280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405140#discussion_r2081009054
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
> @@ -3,32 +3,41 @@
> [...]
> -    sha256 = "sha256-zdmU4GdEVOT8wUgOxJAGsLQEb35O/RUjc8HcYpwIkiM=";
> +    sha256 = "sha256-1tYuZBJFIGwub3wJR/Ms1Dybhn3KMzKYrpgzZEXwqWU=";
>    };
>  
>    nativeBuildInputs = with kdePackages; [
>      wrapQtAppsHook
>      qttools
> +    knotifyconfig

Yes, you are right. :+1:
