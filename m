From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drbd: 9.27.0 -> 9.28.0
Date: Tue, 07 May 2024 20:26:17 +0000
Message-ID: <309777.rc1593041285@nixpkgs.nixlore.dev>
In-Reply-To: <309777.rc1593027870@nixpkgs.nixlore.dev>
References: <309777@nixpkgs.nixlore.dev> <309777.rc1593027870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309777#discussion_r1593041285
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -695,4 +695,6 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `grafana-loki` package was updated to 3.0.0 which includes [breaking changes](https://github.com/grafana/loki/releases/tag/v3.0.0)
>  
> +- `drbd` utils have been bumped to version 9.28.0

It is for different packages (utils and the kernel driver), but let's combine the message...
