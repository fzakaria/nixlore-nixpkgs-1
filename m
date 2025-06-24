From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Tue, 24 Jun 2025 09:59:40 +0000
Message-ID: <419494.rc2163507587@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.282b495860e8@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.282b495860e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2163507587
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -96,7 +96,13 @@
>      github = "0x120581f";
>      githubId = 130835755;
>    };
> -  _0x3f = {
> +  _0x17 = {
> +    email = "nix@nerdbude.com";
> +    name = "0x17";
> +    github = "nerdbude";

Maintainer list should be updated in a separate commit, followed by edits
