From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-ptb: 0.0.136 -> 0.0.140
Date: Mon, 28 Apr 2025 18:40:44 +0000
Message-ID: <400271.rc2064295081@nixpkgs.nixlore.dev>
In-Reply-To: <400271.rc2064267974@nixpkgs.nixlore.dev>
References: <400271@nixpkgs.nixlore.dev> <400271.rc2064267974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400271#discussion_r2064295081
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -10,7 +10,7 @@ let
>      if stdenv.hostPlatform.isLinux then
>        {
>          stable = "0.0.91";
> -        ptb = "0.0.136";
> +        ptb = "0.0.138";
>          canary = "0.0.649";
>          development = "0.0.73";

Was working on a rewrite of our discord package a few months back, really should finish that up.
