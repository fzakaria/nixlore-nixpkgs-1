From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Thu, 30 Nov 2023 20:26:15 +0000
Message-ID: <266976.rc1411223740@nixpkgs.nixlore.dev>
In-Reply-To: <266976.r1758382834@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev> <266976.r1758382834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1411223740
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42107,4 +42109,5 @@ with pkgs;
>    code-maat = callPackage ../development/tools/code-maat {};
>  
>    mdhtml = callPackage ../tools/text/mdhtml { };
> +  gnoll = callPackage ../games/gnoll {};

Use the pkgs/by-name hirerarchy.
