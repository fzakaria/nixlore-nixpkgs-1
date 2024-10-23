From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wxpython: fix build
Date: Wed, 23 Oct 2024 14:00:32 +0000
Message-ID: <350396.rc1812841427@nixpkgs.nixlore.dev>
In-Reply-To: <350396.patch.a746cd20c387@nixpkgs.nixlore.dev>
References: <350396@nixpkgs.nixlore.dev> <350396.patch.a746cd20c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350396#discussion_r1812841427
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
> @@ -58,6 +58,7 @@ buildPythonPackage rec {
>        libpangocairo = "${pango}/lib/libpangocairo-1.0.so";
>        libcairo = "${cairo}/lib/libcairo.so";
>      })
> +    ./0001-tt.patch

Reason in comment
