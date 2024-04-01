From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: use buildGo121Module
Date: Mon, 01 Apr 2024 13:24:33 +0000
Message-ID: <298593.rc1546329890@nixpkgs.nixlore.dev>
In-Reply-To: <298593.rc1546081348@nixpkgs.nixlore.dev>
References: <298593@nixpkgs.nixlore.dev> <298593.rc1546081348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298593#discussion_r1546329890
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
> @@ -1,5 +1,5 @@
>  { lib
> -, buildGoModule
> +, buildGo121Module

@kirillrdy scion is no longer using buildGoModule121, this was only temporary. The issue was fixed upstream.
