From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 11 Feb 2024 22:48:50 +0000
Message-ID: <264087.rc1485680992@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1485680992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -62,6 +62,12 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [hebbot](https://github.com/haecker-felix/hebbot), a Matrix bot to generate "This Week in X" like blog posts. Available as [services.hebbot](#opt-services.hebbot.enable).
>  
> +- [Python Matter
> +  Server](https://github.com/home-assistant-libs/python-matter-server), a
> +  Matter Controller Server exposing websocket connections for use with other
> +  services, notably Home Assistant. Available as
> +  [services.matter-server](#opt-services.matter-server.enable)

```suggestion
- [Python Matter Server](https://github.com/home-assistant-libs/python-matter-server), a
  Matter Controller Server exposing websocket connections for use with other services, notably Home Assistant.
  Available as [services.matter-server](#opt-services.matter-server.enable)
```
keeping links in one line makes them easy searchable. Also we don#t need to adhear to such short lines. They usually just make things complicated. Doing one sentence per line is a pretty good alternative.
