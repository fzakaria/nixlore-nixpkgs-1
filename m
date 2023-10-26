From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 15:40:44 +0000
Message-ID: <263048.rc1373379054@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372756294@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372756294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1373379054
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stytra/default.nix b/pkgs/development/python-modules/stytra/default.nix
> @@ -79,6 +79,9 @@ buildPythonPackage rec {
>      pyserial
>    ];
>  
> +  # module 'pyqtgraph' has no attribute 'GraphicsWindow'

I really have no idea unfortunately.
