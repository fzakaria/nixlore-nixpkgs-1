From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 08:36:24 +0000
Message-ID: <341087.rc1756404155@nixpkgs.nixlore.dev>
In-Reply-To: <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev> <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#discussion_r1756404155
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -1,63 +1,100 @@
> [...]
>        licenses.mit # limine-efi, stb
>        licenses.zlib # tinf
>      ];
> -    # The platforms on that the Liminine binary and helper tools can run, not
> +    # The platforms on that the Limine binary and helper tools can run, not
>      # necessarily the platforms for that bootable images can be created.
>      platforms = platforms.unix;
> +    # Perhaps it'll build on darwin now?

Probably yes
