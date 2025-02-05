From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 05 Feb 2025 20:04:59 +0000
Message-ID: <379688.rc1943596252@nixpkgs.nixlore.dev>
In-Reply-To: <379688.patch.d924d6635fe8@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev> <379688.patch.d924d6635fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#discussion_r1943596252
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -20,9 +20,9 @@ let
>            owner = "nginx";
>            path = "/var/ssl/${host}-ca.pem";
>          };
> -        label = "www_ca";

`label` only makes sense when used with `multirootca` which we're not.
