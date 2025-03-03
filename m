From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.servefile: fix build
Date: Mon, 03 Mar 2025 05:21:51 +0000
Message-ID: <386552.rc1976893010@nixpkgs.nixlore.dev>
In-Reply-To: <386552.patch.303485eecc4e@nixpkgs.nixlore.dev>
References: <386552@nixpkgs.nixlore.dev> <386552.patch.303485eecc4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386552#discussion_r1976893010
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
> @@ -5,6 +5,8 @@
>    pyopenssl,
>    pytestCheckHook,
>    requests,
> +  pythonAtLeast,
> +  legacy-cgi,

nit: let's keep this alphabetized
