From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Tue, 12 Mar 2024 19:50:55 +0000
Message-ID: <295087.rc1522035217@nixpkgs.nixlore.dev>
In-Reply-To: <295087.patch.4b8fa41e8346@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.patch.4b8fa41e8346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1522035217
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -108,10 +104,12 @@ stdenv.mkDerivation rec {
>      ]))
>    ];
>  
> +  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR= "${placeholder "out"}/lib/systemd/system";

https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/environment-variables-go-to-env.md
