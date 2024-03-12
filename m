From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Tue, 12 Mar 2024 19:53:13 +0000
Message-ID: <295087.rc1522037637@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1522035217@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1522035217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1522037637
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -108,10 +104,12 @@ stdenv.mkDerivation rec {
>      ]))
>    ];
>  
> +  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR= "${placeholder "out"}/lib/systemd/system";

Ah! I saw some packages using env but some didn't and I wasn't sure which one was preferred, thanks for the link :)
