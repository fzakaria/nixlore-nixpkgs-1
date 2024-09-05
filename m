From: "vedantmgoyal9" <vedantmgoyal9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliae: init at 0.22.1
Date: Thu, 05 Sep 2024 14:36:22 +0000
Message-ID: <339118.rc1745670272@nixpkgs.nixlore.dev>
In-Reply-To: <339118.rc1745550793@nixpkgs.nixlore.dev>
References: <339118@nixpkgs.nixlore.dev> <339118.rc1745550793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339118#discussion_r1745670272
X-GitHub-Login: vedantmgoyal9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliae/package.nix b/pkgs/by-name/al/aliae/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "-w"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  tags = [
> +    "netgo"
> +    "osusergo"
> +    "static_build"

I copied it from https://github.com/JanDeDobbeleer/aliae/blob/main/src/.goreleaser.yml
