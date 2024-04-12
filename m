From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.9.4 -> 1.0.0
Date: Fri, 12 Apr 2024 10:41:11 +0000
Message-ID: <303152.rc1562378178@nixpkgs.nixlore.dev>
In-Reply-To: <303152.patch.b701934eaaa6@nixpkgs.nixlore.dev>
References: <303152@nixpkgs.nixlore.dev> <303152.patch.b701934eaaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303152#discussion_r1562378178
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -456,6 +456,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [Lilypond](https://lilypond.org/index.html) and [Denemo](https://www.denemo.org) are now compiled with Guile 3.0.
>  
> +- Garage has been updated to v1.x.x. Users should read the [https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v1.0.0](upstream release notes) and follow the documentation when changing over their `services.garage.package` and performing this manual upgrade.

Link brackets are the other way around:
```
[upstream release notes](https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v1.0.0)
```
