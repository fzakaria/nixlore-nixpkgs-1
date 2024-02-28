From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: 1.7.1 -> 1.8.1
Date: Wed, 28 Feb 2024 10:30:14 +0000
Message-ID: <291404.rc1505724819@nixpkgs.nixlore.dev>
In-Reply-To: <291404.patch.9f269d495c75@nixpkgs.nixlore.dev>
References: <291404@nixpkgs.nixlore.dev> <291404.patch.9f269d495c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291404#discussion_r1505724819
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -29,41 +28,30 @@
> [...]
> -    pythonRelaxDepsHook
> -  ];
> -
> -  pythonRelaxDeps = [
> -    # platformdirs 4.x is backwards compatible; https://github.com/python-poetry/poetry/commit/eb80d10846f7336b0b2a66ce2964e72dffee9a1c
> -    "platformdirs"
> -    # xattr 1.0 is backwards compatible modulo dropping Python 2 support: https://github.com/xattr/xattr/compare/v0.10.0...v1.0.0
> -    "xattr"

great to see these being removed!
