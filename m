From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Mon, 04 Nov 2024 00:28:51 +0000
Message-ID: <343156.rc1827103427@nixpkgs.nixlore.dev>
In-Reply-To: <343156.rc1824105773@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev> <343156.rc1824105773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#discussion_r1827103427
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38574,4 +38574,8 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +
> +  slackdump = callPackage ../by-name/sl/slackdump/package.nix {
> +    buildGoModule = buildGo123Module;

@kirillrdy Sorry for this. I forget to reset on the newest when I edit on a diffrent machine. Anyway, darwin still fails.
