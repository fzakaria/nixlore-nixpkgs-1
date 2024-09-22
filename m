From: "bjesus" <bjesus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipet: init at 0.2.1
Date: Sun, 22 Sep 2024 14:28:05 +0000
Message-ID: <343724.rc1770567196@nixpkgs.nixlore.dev>
In-Reply-To: <343724.rc1770565737@nixpkgs.nixlore.dev>
References: <343724@nixpkgs.nixlore.dev> <343724.rc1770565737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343724#discussion_r1770567196
X-GitHub-Login: bjesus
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

I don't think it actually works though - `pipet completion bash` doesn't do anything. I will look into that in the Pipet project, and if I get it working, I'll make a new Pipet release and update the nixpkg accordingly?
