From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslviewer: 1.6.8 -> 3.2.4
Date: Tue, 11 Jun 2024 09:35:26 +0000
Message-ID: <316405.rc1634533684@nixpkgs.nixlore.dev>
In-Reply-To: <316405.patch.e8567f64d750@nixpkgs.nixlore.dev>
References: <316405@nixpkgs.nixlore.dev> <316405.patch.e8567f64d750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316405#discussion_r1634533684
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -1,60 +1,51 @@
> [...]
> -    export PYTHONPATH=$PYTHONPATH:$(toPythonPath "$out")
> -  '';
> -
> -  postInstall = ''
> -    wrapPythonPrograms
> -  '';
> 
>    meta = with lib; {

please set `meta.mainProgram`
