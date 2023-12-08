From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.4.3 -> 0.5.1
Date: Fri, 08 Dec 2023 11:50:08 +0000
Message-ID: <272748.rc1420331584@nixpkgs.nixlore.dev>
In-Reply-To: <272748.patch.649a852ca8f5@nixpkgs.nixlore.dev>
References: <272748@nixpkgs.nixlore.dev> <272748.patch.649a852ca8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272748#discussion_r1420331584
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -84,7 +88,6 @@ stdenv.mkDerivation rec {
>      "-Denable_http=true"

Use lib.meson* functions (you can find them documented at lib/strings.nix).
