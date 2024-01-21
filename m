From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Some staging fixes
Date: Sun, 21 Jan 2024 11:26:16 +0000
Message-ID: <282536.rc1460819524@nixpkgs.nixlore.dev>
In-Reply-To: <282536.rc1460813634@nixpkgs.nixlore.dev>
References: <282536@nixpkgs.nixlore.dev> <282536.rc1460813634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282536#discussion_r1460819524
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -78,10 +78,10 @@ in buildPythonPackage {
>    # Relax deps a bit
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace 'meson-python>=0.12.1,<0.15.0' 'meson-python' \
> -      --replace 'numpy==' 'numpy>=' \
> -      --replace "pybind11>=2.10.4,<2.11.1" "pybind11>=2.10.4,<2.12.0" \
> -      --replace 'wheel<0.41.0' 'wheel'

Done, and #282506 should be retargeted to -next then.
