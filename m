From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] listmonk: 2.5.1 -> 3.0.0
Date: Sat, 17 Feb 2024 18:22:37 +0000
Message-ID: <286523.rc1493381989@nixpkgs.nixlore.dev>
In-Reply-To: <286523.patch.1d399850788f@nixpkgs.nixlore.dev>
References: <286523@nixpkgs.nixlore.dev> <286523.patch.1d399850788f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286523#discussion_r1493381989
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
> @@ -44,10 +36,10 @@ buildGoModule rec {
> [...]
>        ];
>      in
> -      ''
> -        stuffbin -a stuff -in $out/bin/listmonk -out $out/bin/listmonk \
> -          ${lib.concatStringsSep " " vfsMappings}
> -      '';
> +    ''
> +      stuffbin -a stuff -in $out/bin/listmonk -out $out/bin/listmonk \

Can you move the formatting changes in their own commit? This will make the blame/log cleaner.
