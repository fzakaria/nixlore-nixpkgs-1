From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Mon, 17 Jun 2024 10:28:40 +0000
Message-ID: <320060.rc1642585512@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.f8639ea08de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1642585512
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -15,6 +15,8 @@
>  
>  - [Quickwit](https://quickwit.io), sub-second search & analytics engine on cloud storage. Available as [services.quickwit](options.html#opt-services.quickwit).
>  
> +- [HomeBox](https://github.com/hay-kot/homebox/) Homebox is the inventory and organization system built for the Home User [services.homebox](#opt-services.homebox.enable).

```suggestion
- [HomeBox](https://github.com/hay-kot/homebox/): the inventory and organization system built for the Home User. Available as [services.homebox](#opt-services.homebox.enable).
```
