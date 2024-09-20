From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Fri, 20 Sep 2024 08:43:24 +0000
Message-ID: <343156.rc1768226838@nixpkgs.nixlore.dev>
In-Reply-To: <343156.rc1768207722@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev> <343156.rc1768207722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#discussion_r1768226838
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  buildGo123Module,

The package in by-name is not at all-packages.nix. I wonder what you mean to do.
