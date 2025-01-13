From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: add support for amshan
Date: Mon, 13 Jan 2025 08:52:33 +0000
Message-ID: <355055.rc1912846357@nixpkgs.nixlore.dev>
In-Reply-To: <355055.rc1912567917@nixpkgs.nixlore.dev>
References: <355055@nixpkgs.nixlore.dev> <355055.rc1912567917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355055#discussion_r1912846357
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amshan/default.nix b/pkgs/development/python-modules/amshan/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    construct
> +    paho-mqtt
> +    pyserial-asyncio
> +  ];
> +

I added pytestCheckHook and the tests pass.
