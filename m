From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sun, 03 Dec 2023 03:39:56 +0000
Message-ID: <271772.rc1412941972@nixpkgs.nixlore.dev>
In-Reply-To: <271772.rc1412891674@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.rc1412891674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1412941972
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -12,21 +12,31 @@ in
> [...]
> +          ".tar.gz"
> +        ];
> +    in fetchurl {
> +      urls = map mkUrl (lib.attrsets.cartesianProductOfSets {
> +        urlStem = [ "" "https://web.archive.org/web/" ];
> +        archSuffix = [ "_x86_64" "" ];
> +      });
> +      sha256 = "0nkyidxyp8r7jgdjld6f1bsk59927rw0n1n4j492ncwblwszmp0j";

Resolved in https://github.com/NixOS/nixpkgs/pull/271772/commits/51869a32f98f8a7d42e46f2e00259c014a24de8a.
