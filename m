From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Tue, 26 Dec 2023 22:32:32 +0000
Message-ID: <276547.rc1436633519@nixpkgs.nixlore.dev>
In-Reply-To: <276547.patch.e837f4623dae@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.patch.e837f4623dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1436633519
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -22,6 +22,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [Guix](https://guix.gnu.org), a functional package manager inspired by Nix. Available as [services.guix](#opt-services.guix.enable).
>  
> +- [pyload](https://pyload.net/), a FOSS download manager written in Python. Available as [services.pyload](#opt-services.pyload.enable)

Missed that on the last self-review.

```suggestion
- [pyLoad](https://pyload.net/), a FOSS download manager written in Python. Available as [services.pyload](#opt-services.pyload.enable)
```
