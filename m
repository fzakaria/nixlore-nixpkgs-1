From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{sysctl,caddy}: improvements for `net.core.wmem_max`
Date: Fri, 15 Dec 2023 03:32:04 +0000
Message-ID: <274110.rc1427513013@nixpkgs.nixlore.dev>
In-Reply-To: <274110.patch.439350753ed2@nixpkgs.nixlore.dev>
References: <274110@nixpkgs.nixlore.dev> <274110.patch.439350753ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274110#discussion_r1427513013
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -67,6 +67,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    `globalRedirect` can now have redirect codes other than 301 through
>    `redirectCode`.
>  
> +- [](#opt-boot.kernel.sysctl) [`"net.core.wmem_max"`](#opt-boot.kernel.sysctl._net.core.wmem_max_) changed from a string to an integer because of the addition of a custom merge option (taking the highest value defined to avoid conflicts between 2 services trying to set that value), just as [`"net.core.rmem_max"`](#opt-boot.kernel.sysctl._net.core.rmem_max_) since 22.11.

```suggestion
- [boot.kernel.sysctl."net.core.wmem_max"](#opt-boot.kernel.sysctl._net.core.wmem_max_) changed from a string to an integer because of the addition of a custom merge option (taking the highest value defined to avoid conflicts between 2 services trying to set that value), just as [boot.kernel.sysctl."net.core.rmem_max"](#opt-boot.kernel.sysctl._net.core.rmem_max_) since 22.11.
```
