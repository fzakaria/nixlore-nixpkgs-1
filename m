From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.slack-sdk: 3.33.3 -> 3.33.4
Date: Fri, 22 Nov 2024 13:19:31 +0000
Message-ID: <358119.rc1853905014@nixpkgs.nixlore.dev>
In-Reply-To: <358119.patch.c104826f0cf9@nixpkgs.nixlore.dev>
References: <358119@nixpkgs.nixlore.dev> <358119.patch.c104826f0cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358119#discussion_r1853905014
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
> @@ -1,35 +1,38 @@
> [...]
>    psutil,
>    pytest-asyncio,
>    pytestCheckHook,
> -  setuptools,
> -  sqlalchemy,
> -  websocket-client,
> -  websockets,
>  }:

Please revert this. If one wants to grouping the inputs for a second time I'm fine with that but for the modules I maintain I prefer to keep it aligned with the style of the majority of available Python modules in nixpkgs.
