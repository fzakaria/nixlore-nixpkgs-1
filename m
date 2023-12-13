From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Wed, 13 Dec 2023 21:20:22 +0000
Message-ID: <270997.rc1425896499@nixpkgs.nixlore.dev>
In-Reply-To: <270997.rc1425860234@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev> <270997.rc1425860234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#discussion_r1425896499
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/3.1.2.nix b/pkgs/development/tools/build-managers/scons/3.1.2.nix
> @@ -36,3 +45,4 @@ python3.pkgs.buildPythonApplication {
>      maintainers = with lib.maintainers; [ AndersonTorres ];
>    };
>  }
> +# TODO: patch to get rid of distutils and other deprecations

I don't believe they will care about an older release from December 2019.
It would be easier to get rid of the softwares that require Scons 3.1.2 instead.
