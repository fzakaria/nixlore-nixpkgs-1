From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Mon, 20 Nov 2023 09:07:10 +0000
Message-ID: <265789.rc1398847842@nixpkgs.nixlore.dev>
In-Reply-To: <265789.rc1398187387@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.rc1398187387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1398847842
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -1,64 +1,77 @@
> [...]
> -    "cryptography"
> -    "protobuf"
> -    "python-dateutil"
> -    "spsdk"
> -    "typing_extensions"
> -  ];
> -
>    # libnitrokey is not propagated to users of the pynitrokey Python package.

In general I prefer maintaining an explicit list, but at the moment when upstream still changes frequently, maybe `pythonRelaxDeps = true;` is also acceptable. (you may resolve my other comments, they are fine)
