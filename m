From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Sat, 22 Jun 2024 19:25:20 +0000
Message-ID: <320475.rc1649776129@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1649776129
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    platforms = platforms.freebsd;
> +    license = with licenses; [
> +      cddl
> +      bsd2
> +    ];
> +  };

```suggestion
  meta = {
    platforms = lib.platforms.freebsd;
    license = with lib.licenses; [
      cddl
      bsd2
    ];
  };
```
