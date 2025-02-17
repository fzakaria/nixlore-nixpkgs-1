From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcraft: 8.6.1 -> 8.7.0
Date: Mon, 17 Feb 2025 11:13:26 +0000
Message-ID: <382798.rc1958054022@nixpkgs.nixlore.dev>
In-Reply-To: <382798.patch.11c21de1bc52@nixpkgs.nixlore.dev>
References: <382798@nixpkgs.nixlore.dev> <382798.patch.11c21de1bc52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382798#discussion_r1958054022
X-GitHub-Login: drupol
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

Just for my own info, what's the difference with `setuptools`?
