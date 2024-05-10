From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Another batch of release not edits
Date: Fri, 10 May 2024 10:28:33 +0000
Message-ID: <310538.rc1596578342@nixpkgs.nixlore.dev>
In-Reply-To: <310538.rc1596573410@nixpkgs.nixlore.dev>
References: <310538@nixpkgs.nixlore.dev> <310538.rc1596573410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310538#discussion_r1596578342
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -698,7 +698,7 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `drbd` out-of-tree Linux kernel driver has been added in version 9.2.7. With it the DRBD 9.x features can be used instead of the 8.x features provided by the 8.4.11 in-tree driver.
>  
> -- `oils-for-unix`, the oil shell's c++ version is now available. The python version is still available as `oil`.
> +- `oils-for-unix` is now the attribute name for the oil shell's c++ version. The python version is still available as `oil`.

OK, I've removed it by force-pushing.

I was a bit confused by having an email notification about the suggestion, but not seeing it anywhere on GH: I guess you removed it before I started looking for it. (And then I re-created it myself.) Anyway, it's gone now.
