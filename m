From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] home-assistant: 2024.1.2 -> 2024.1.3
Date: Wed, 17 Jan 2024 08:20:11 +0000
Message-ID: <280587.rc1454914175@nixpkgs.nixlore.dev>
In-Reply-To: <280587.patch.c143177e25c0@nixpkgs.nixlore.dev>
References: <280587@nixpkgs.nixlore.dev> <280587.patch.c143177e25c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280587#discussion_r1454914175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyasyncore/default.nix b/pkgs/development/python-modules/pyasyncore/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "asyncore"
> +  ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = with lib; {
> +    description = "Make asyncore available for Python 3.12 onwards";
> +    homepage = "https://github.com/simonrob/pyasyncore";

That's pfl2 https://github.com/simonrob/pyasyncore/blob/master/LICENSE
