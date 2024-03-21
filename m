From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mscompress: init at 0.4
Date: Thu, 21 Mar 2024 11:06:58 +0000
Message-ID: <297688.rc1533672551@nixpkgs.nixlore.dev>
In-Reply-To: <297688.patch.c57a5dc50dc3@nixpkgs.nixlore.dev>
References: <297688@nixpkgs.nixlore.dev> <297688.patch.c57a5dc50dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297688#discussion_r1533672551
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mscompress/package.nix b/pkgs/by-name/ms/mscompress/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    install -Dm444 -t $out/share/doc/${finalAttrs.pname} ChangeLog README TODO
> +  '';
> +
> +  meta = with lib; {
> +    description = ''Microsoft "compress.exe/expand.exe" compatible (de)compressor'';
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ peterhoeg ];
> +    platforms = platforms.all;

Does it have a `mainProgram`?
