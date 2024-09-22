From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipet: init at 0.2.1
Date: Sun, 22 Sep 2024 14:32:55 +0000
Message-ID: <343724.rc1770568362@nixpkgs.nixlore.dev>
In-Reply-To: <343724.rc1770565737@nixpkgs.nixlore.dev>
References: <343724@nixpkgs.nixlore.dev> <343724.rc1770565737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343724#discussion_r1770568362
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipet/package.nix b/pkgs/by-name/pi/pipet/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.currentSha=${src.rev}"
> +  ];
> +
> +  doCheck = false;
> +

Yes, please check out https://github.com/urfave/cli/blob/main/docs/v2/examples/bash-completions.md#distribution-and-persistent-autocompletion
