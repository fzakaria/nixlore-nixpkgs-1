From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcraft: 8.6.1 -> 8.7.0
Date: Mon, 17 Feb 2025 11:15:30 +0000
Message-ID: <382798.rc1958056682@nixpkgs.nixlore.dev>
In-Reply-To: <382798.rc1958054022@nixpkgs.nixlore.dev>
References: <382798@nixpkgs.nixlore.dev> <382798.rc1958054022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382798#discussion_r1958056682
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
> @@ -110,10 +101,11 @@ python3Packages.buildPythonApplication rec {
>      validators
>    ];
>  
> -  build-system = with python3Packages; [ setuptools ];
> +  build-system = with python3Packages; [ setuptools-scm ];

`setuptools-scm` can use the VCS system to automatically determine version (such as the git tag, for example)
