From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procodile: 1.0.23 -> 1.0.26
Date: Wed, 28 May 2025 00:55:38 +0000
Message-ID: <410547.rc2110632123@nixpkgs.nixlore.dev>
In-Reply-To: <410547@nixpkgs.nixlore.dev>
References: <410547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410547#discussion_r2110632123
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/procodile/package.nix b/pkgs/by-name/pr/procodile/package.nix
> @@ -20,6 +20,6 @@ bundlerApp {
>        nicknovitski
>      ];
>      platforms = platforms.unix;
> -    mainProgram = "procodile";
> +    mainProgram = pname;

please revert this change, it is considered an anti pattern to use pname due to it being possible to override
