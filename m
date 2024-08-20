From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wxpython: fix build
Date: Tue, 20 Aug 2024 07:30:03 +0000
Message-ID: <326142.rc1722824990@nixpkgs.nixlore.dev>
In-Reply-To: <326142.patch.441304966497@nixpkgs.nixlore.dev>
References: <326142@nixpkgs.nixlore.dev> <326142.patch.441304966497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326142#discussion_r1722824990
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
> @@ -61,6 +67,15 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    cp ${waf_2_0_25} bin/waf-2.0.25

Suggestion: link [the issue you filed upstream](https://github.com/wxWidgets/Phoenix/issues/2575) here for discoverability.
