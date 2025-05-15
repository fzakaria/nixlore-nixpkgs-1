From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Thu, 15 May 2025 16:58:17 +0000
Message-ID: <405980.rc2091621141@nixpkgs.nixlore.dev>
In-Reply-To: <405980.rc2091210157@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev> <405980.rc2091210157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#discussion_r2091621141
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -8,17 +8,15 @@
>    pyopenssl,
>    pytest-asyncio,
>    pytestCheckHook,
> -  pythonOlder,
>    pytz,
> +  stdenvNoCC,

Done.
