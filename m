From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Wed, 13 Dec 2023 20:38:13 +0000
Message-ID: <270997.rc1425860234@nixpkgs.nixlore.dev>
In-Reply-To: <270997.patch.5448caf9476e@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev> <270997.patch.5448caf9476e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#discussion_r1425860234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/3.1.2.nix b/pkgs/development/tools/build-managers/scons/3.1.2.nix
> @@ -36,3 +45,4 @@ python3.pkgs.buildPythonApplication {
>      maintainers = with lib.maintainers; [ AndersonTorres ];
>    };
>  }
> +# TODO: patch to get rid of distutils and other deprecations

we should report that to upstream. There are thousands of packages having this problem.
