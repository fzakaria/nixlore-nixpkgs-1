From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Sat, 20 Apr 2024 13:39:09 +0000
Message-ID: <289664.rc1573287986@nixpkgs.nixlore.dev>
In-Reply-To: <289664.rc1511838952@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.rc1511838952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1573287986
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      icon = "gitbutler";
> +      terminal = false;
> +      type = "Application";
> +    })
> +  ];
> +
> +  meta = gitbutler-ui.meta // {
> +    description = "A Git client for simultaneous branches on top of your existing workflow.";

Where is "no A in the front" stated?

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes doesn't.

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description even puts a right example with this.

I don't think the A at the beginning caused any problems. In fact, in most cases it even makes the description read more fluently.
