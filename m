From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Tue, 29 Oct 2024 13:26:34 +0000
Message-ID: <326772.rc1820797185@nixpkgs.nixlore.dev>
In-Reply-To: <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1820797185
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    cp -prv -t $dst_bin \
> +        s7-nrepl
> +    ln -s $dst_bin/s7-nrepl $dst_bin/s7
> +
> +    cp -prv -t $dst_lib \
> +        s7.c \
> +        s7.h

So, in what usecase it is better to have `s7` package install the sources than to have them taken from `s7.src`?
