From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: 20.0.688 -> 20.5.278
Date: Sun, 14 Jul 2024 13:54:02 +0000
Message-ID: <326574.rc1677140149@nixpkgs.nixlore.dev>
In-Reply-To: <326574.rc1677126540@nixpkgs.nixlore.dev>
References: <326574@nixpkgs.nixlore.dev> <326574.rc1677126540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326574#discussion_r1677140149
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -1,11 +1,11 @@
> [...]
> -  version = "20.0.688";
> +  version = "20.5.278";
>    eulaDate = "2021-10-13";
> -  src = requireFile rec {
> +  src = requireFile {
>      name = "houdini-${version}-linux_x86_64_gcc11.2.tar.gz";
> -    sha256 = "99f9088824c328de9d351f037f26ff1cba960fbd9b4e2ed1d52601680d3512a6";
> +    sha256 = "3b9a00a220e2bbec6b9837d39e294fa99b9ef3e7575531e72b4cab5fa9a84d27";

yes, i've converted the same way, already tested locally that it builds correctly
