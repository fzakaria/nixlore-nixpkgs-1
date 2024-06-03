From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-tauri package can not be used to build appimages for tauri apps
Date: Mon, 03 Jun 2024 18:00:42 +0000
Message-ID: <295720.c2145811085@nixpkgs.nixlore.dev>
In-Reply-To: <295720@nixpkgs.nixlore.dev>
References: <295720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295720#issuecomment-2145811085
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, I have investigated a little further.

it seems that the missing https://nixos.wiki/wiki/Rust#Installation_via_rustup  is part of the glib.dev  package.

--> `nix-locate --top-level /share/glib-2.0/schemas`

--> I found this version here, configuring rust with rustup:

https://nixos.wiki/wiki/Rust#Installation_via_rustup

it sets some env variables and installes gib.dev. I tried several things with that, but still the same error.
