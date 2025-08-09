From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-extlinux-compatible: Add option to set extlinux.conf prompt value
Date: Sat, 09 Aug 2025 19:35:19 +0000
Message-ID: <319400.rc2264939127@nixpkgs.nixlore.dev>
In-Reply-To: <319400.patch.cdd32224a357@nixpkgs.nixlore.dev>
References: <319400@nixpkgs.nixlore.dev> <319400.patch.cdd32224a357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319400#discussion_r2264939127
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -130,6 +132,10 @@ MENU TITLE ------------------------------------------------------------
>  TIMEOUT $timeout
>  EOF
>  
> +if [ ! -z "$prompt" ]; then

```suggestion
if [ -n "$prompt" ]; then
```
