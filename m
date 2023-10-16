From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] janet: 1.31 -> 1.32.1
Date: Mon, 16 Oct 2023 10:50:33 +0000
Message-ID: <261147.rc1360476912@nixpkgs.nixlore.dev>
In-Reply-To: <261147.rc1359799857@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev> <261147.rc1359799857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147#discussion_r1360476912
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -29,11 +36,26 @@ stdenv.mkDerivation rec {
>      $out/bin/janet -e '(+ 1 2 3)'
>    '';

it didn't work it seems, not sure how to proceed
