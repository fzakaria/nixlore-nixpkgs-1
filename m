From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Mon, 12 Feb 2024 16:42:37 +0000
Message-ID: <287633.rc1486472940@nixpkgs.nixlore.dev>
In-Reply-To: <287633.rc1485687933@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.rc1485687933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1486472940
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -473,4 +473,56 @@ rec {
>      '') {};
>    };
>  
> +  envvars = {

I'll have a go at documenting it, addressing the questions. I'll ping you when it's ready, so you can look through it.
