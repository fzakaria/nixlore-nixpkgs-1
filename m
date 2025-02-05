From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docling: init at 2.17.0
Date: Wed, 05 Feb 2025 14:01:06 +0000
Message-ID: <359783.rc1942999093@nixpkgs.nixlore.dev>
In-Reply-To: <359783.patch.371745963769@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev> <359783.patch.371745963769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783#discussion_r1942999093
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
> @@ -47,6 +59,8 @@ buildPythonPackage rec {
>      "docling_core"
>    ];
>  
> +  doCheck = false;

Any particular reason why tests were disabled here?
