From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isync: 1.4.4 -> 1.5.0
Date: Thu, 19 Sep 2024 12:10:18 +0000
Message-ID: <331813.rc1766718778@nixpkgs.nixlore.dev>
In-Reply-To: <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
References: <331813@nixpkgs.nixlore.dev> <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331813#discussion_r1766718778
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -6,22 +6,17 @@
> [...]
> -  patches = [
> -    # Fixes "Fatal: buffer too small" error
> -    ./0001-Increase-imap_vprintf-buffer-size.patch
> -    # Fix #202595: SSL error "Socket error: ... unexpected eof while reading"
> -    # Source: https://sourceforge.net/p/isync/isync/ci/b6c36624f04cd388873785c0631df3f2f9ac4bf0/
> -    ./work-around-unexpected-EOF-error-messages-at-end-of-SSL-connections.patch
> -  ];
> +  # Fixes "Fatal: buffer too small" error

Do we have a link to an upstream bug/issue to put here?
