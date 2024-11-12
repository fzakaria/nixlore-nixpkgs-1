From: "hackerncoder" <hackerncoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Tue, 12 Nov 2024 21:55:21 +0000
Message-ID: <352162.rc1838823147@nixpkgs.nixlore.dev>
In-Reply-To: <352162.rc1838814471@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev> <352162.rc1838814471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#discussion_r1838823147
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -1,75 +1,91 @@
> [...]
>      unzip
>    ];
>    buildInputs = [
>      c-ares
>      cryptopp
>      curl
>      ffmpeg
> +    freeimage

No. I don't think so, it's "used to manage thumbnails/previews" (https://github.com/meganz/sdk/blob/master/examples/win32/README.md?plain=1#L50). I'll disable it.
