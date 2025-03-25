From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.whisper: cleanup
Date: Tue, 25 Mar 2025 23:57:06 +0000
Message-ID: <382964.rc2013085907@nixpkgs.nixlore.dev>
In-Reply-To: <382964.patch.3a3e15f9986e@nixpkgs.nixlore.dev>
References: <382964@nixpkgs.nixlore.dev> <382964.patch.3a3e15f9986e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382964#discussion_r2013085907
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -61,49 +53,67 @@ buildPythonPackage rec {
> [...]
> +    "django-tagging"
> +  ];
> 
>    # Carbon-s default installation is /opt/graphite. This env variable ensures
>    # carbon is installed as a regular Python module.
>    GRAPHITE_NO_PREFIX = "True";
> 
>    preConfigure = ''

Should be `postPatch`
