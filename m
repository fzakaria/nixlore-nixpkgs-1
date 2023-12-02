From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: deprecate `libelf` package in favor of `elfutils`
Date: Sat, 02 Dec 2023 01:57:48 +0000
Message-ID: <271568.rc1412700198@nixpkgs.nixlore.dev>
In-Reply-To: <271568.patch.a18b7eec90aa@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev> <271568.patch.a18b7eec90aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568#discussion_r1412700198
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config meson ninja ];
> -  buildInputs = [ lv2 lilv curl libelf ];

It wasn't used.
