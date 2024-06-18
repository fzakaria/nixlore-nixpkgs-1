From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmo-[bsc,bts,ggsn,sgsn,hlr]: add mainProgram to meta
Date: Tue, 18 Jun 2024 18:49:49 +0000
Message-ID: <317778.rc1644908477@nixpkgs.nixlore.dev>
In-Reply-To: <317778.rc1644825241@nixpkgs.nixlore.dev>
References: <317778@nixpkgs.nixlore.dev> <317778.rc1644825241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317778#discussion_r1644908477
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/osmocom/osmo-bts/default.nix b/pkgs/servers/osmocom/osmo-bts/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.agpl3Plus;
>      maintainers = with lib.maintainers; [ janik ];
>      platforms = lib.platforms.linux;
> +    mainProgram = "osmo-bts";

You are right. I overlooked that. Since, there are multiple options and it depends on which back-end you want use, does mainProgram even make sense here?
