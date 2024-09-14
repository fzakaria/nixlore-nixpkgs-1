From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Sat, 14 Sep 2024 06:55:22 +0000
Message-ID: <338351.rc1759683301@nixpkgs.nixlore.dev>
In-Reply-To: <338351.patch.6b57adbbea01@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev> <338351.patch.6b57adbbea01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#discussion_r1759683301
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    '';
> +  };
> +
> +  meta = {
> +    description = "Graphical configuration utility for RouterOS-based devices";
> +    homepage = "https://mikrotik.com";
> +    downloadPage = "https://mikrotik.com/download";
> +    changelog = "https://wiki.mikrotik.com/wiki/Winbox_changelog";

Maybe once winbox 4 goes out of beta this URL will be correct, but right now this is winbox 3.x changelog. `https://download.mikrotik.com/routeros/winbox/4.0beta6/CHANGELOG` has the changelog (but it's always downloaded)
