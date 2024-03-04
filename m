From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Mon, 04 Mar 2024 21:46:01 +0000
Message-ID: <289664.rc1511838952@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1511838952
X-GitHub-Login: SuperSandro2000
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

With my other review comment the description gets already set to this plus it will be compliant with the contributing guide which states that no A in the front or dot at the end should be.
