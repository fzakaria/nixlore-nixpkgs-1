From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: inherit enableParallelBuilding
Date: Wed, 04 Sep 2024 02:51:16 +0000
Message-ID: <339335.rc1742917506@nixpkgs.nixlore.dev>
In-Reply-To: <339335.rc1742860625@nixpkgs.nixlore.dev>
References: <339335@nixpkgs.nixlore.dev> <339335.rc1742860625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339335#discussion_r1742917506
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -25,6 +25,8 @@ buildDotnetModule (finalAttrs: {
>      hash = "sha256-FzQphMhiC1g+6qmk/R1v4rq2ldy35NcaWm0RR1UlwLA=";
>    };
>  
> +  enableParallelBuilding = false;

It was in the first nixpkgs-review, on aarch64-linux.  Something we should look into.
