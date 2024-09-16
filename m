From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.gn-mode-from-sources: add maintainer
Date: Mon, 16 Sep 2024 14:53:27 +0000
Message-ID: <342253.rc1761318567@nixpkgs.nixlore.dev>
In-Reply-To: <342253.patch.85c1a1f3abad@nixpkgs.nixlore.dev>
References: <342253@nixpkgs.nixlore.dev> <342253.patch.85c1a1f3abad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342253#discussion_r1761318567
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17635,6 +17635,13 @@
> [...]
>      githubId = 11363539;
>    };
> +  rennsax = {
> +    name = "Bojun Ren";
> +    email = "bj.ren.coding@outlook.com";
> +    github = "rennsax";
> +    githubId = 93167100;
> +    keys = [ { fingerprint = "9075 CEF8 9850 D261 6599  641A A2C9 36D5 B88C 139C"; } ];

This fingerprint does not match the one signing commits.  I guess you use a subkey to sign commits, right?
