From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultPkgConfigPackages.orte: drop
Date: Sun, 04 May 2025 15:14:22 +0000
Message-ID: <404127.rc2072642306@nixpkgs.nixlore.dev>
In-Reply-To: <404127.rc2072637954@nixpkgs.nixlore.dev>
References: <404127@nixpkgs.nixlore.dev> <404127.rc2072637954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404127#discussion_r2072642306
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
> @@ -726,11 +726,6 @@
>          "openssl"
>        ]
>      },
> -    "orte": {
> -      "attrPath": [
> -        "openmpi"

prrte is a seperate package now. Just deleting entry should be fine.
