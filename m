From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Fri, 20 Sep 2024 08:57:43 +0000
Message-ID: <343156.rc1768246391@nixpkgs.nixlore.dev>
In-Reply-To: <343156.rc1768207722@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev> <343156.rc1768207722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#discussion_r1768246391
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  buildGo123Module,

No package do that. The reason why use Go123 is the default go in nix is too old to build. It's not an override but the neccessary thing to build the package.

https://github.com/NixOS/nixpkgs/blob/574d4f7f7616c8e25dd9fc3b405525f7f2afe115/pkgs/by-name/hu/hugo/package.nix#L3
