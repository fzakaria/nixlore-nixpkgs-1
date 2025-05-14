From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.49.0 -> 0.51.0
Date: Wed, 14 May 2025 17:57:09 +0000
Message-ID: <407079.rc2089465267@nixpkgs.nixlore.dev>
In-Reply-To: <407079.rc2089426852@nixpkgs.nixlore.dev>
References: <407079@nixpkgs.nixlore.dev> <407079.rc2089426852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407079#discussion_r2089465267
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -15,9 +15,9 @@
>    pytest-asyncio,
>    pytestCheckHook,
>    pythonAtLeast,
> -  pythonOlder,
>    respx,
>    sniffio,
> +  stdenvNoCC,

It doesn’t pull `stdenv` into the closure though, it’s just for evaluation purposes.
