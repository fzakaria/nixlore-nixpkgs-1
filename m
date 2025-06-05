From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dive: add shell completion
Date: Thu, 05 Jun 2025 02:17:15 +0000
Message-ID: <414102.rc2127811146@nixpkgs.nixlore.dev>
In-Reply-To: <414102.rc2127794054@nixpkgs.nixlore.dev>
References: <414102@nixpkgs.nixlore.dev> <414102.rc2127794054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414102#discussion_r2127811146
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dive/package.nix b/pkgs/by-name/di/dive/package.nix
> @@ -35,6 +39,13 @@ buildGoModule rec {
>      "-X main.version=${version}"
>    ];
>  
> +  postInstall = ''

Good catch! Still relatively new to this stuff 😅
