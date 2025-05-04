From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultPkgConfigPackages.orte: drop
Date: Sun, 04 May 2025 14:53:39 +0000
Message-ID: <404127.rc2072637954@nixpkgs.nixlore.dev>
In-Reply-To: <404127.patch.be4ef836aac9@nixpkgs.nixlore.dev>
References: <404127@nixpkgs.nixlore.dev> <404127.patch.be4ef836aac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404127#discussion_r2072637954
X-GitHub-Login: doronbehar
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

Continuing from @markuskowa's comment, maybe if you'd put `"prrte"` here instead of `"openmpi"` it will work?
