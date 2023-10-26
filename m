From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 08:05:30 +0000
Message-ID: <263048.rc1372756294@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.0775491b8b7e@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.0775491b8b7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372756294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stytra/default.nix b/pkgs/development/python-modules/stytra/default.nix
> @@ -79,6 +79,9 @@ buildPythonPackage rec {
>      pyserial
>    ];
>  
> +  # module 'pyqtgraph' has no attribute 'GraphicsWindow'

Is this just a problem of the tests or is the library incompatible?
