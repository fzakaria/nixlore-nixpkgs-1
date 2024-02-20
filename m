From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Tue, 20 Feb 2024 06:52:05 +0000
Message-ID: <289664.rc1495319536@nixpkgs.nixlore.dev>
In-Reply-To: <289664.rc1493833215@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.rc1493833215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1495319536
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      terminal = false;
> +      type = "Application";
> +    })
> +  ];
> +
> +  meta = gitbutler-ui.meta // {
> +    description = "A Git client for simultaneous branches on top of your existing workflow.";
> +    platforms = with lib.platforms; linux ++ darwin;

Upstream only claims to support Linux and macOS, so I marked it as such. Is there a precedent for doing otherwise?
