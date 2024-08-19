From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: fix runtime dependencies
Date: Mon, 19 Aug 2024 06:37:23 +0000
Message-ID: <334633.rc1721277619@nixpkgs.nixlore.dev>
In-Reply-To: <334633.patch.c53178613a94@nixpkgs.nixlore.dev>
References: <334633@nixpkgs.nixlore.dev> <334633.patch.c53178613a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334633#discussion_r1721277619
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hwinfo/default.nix b/pkgs/tools/system/hwinfo/default.nix
> @@ -1,10 +1,14 @@
> [...]
> +  fetchFromGitHub,
> +  flex,
> +  libuuid,
> +  libx86emu,
> +  perl,
> +  kmod,
> +  systemdMinimal,
> +  makeBinaryWrapper,

```suggestion
```
