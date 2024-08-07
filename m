From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 07 Aug 2024 08:42:04 +0000
Message-ID: <286496.rc1706621032@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1704177595@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1704177595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1706621032
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nf-core/default.nix b/pkgs/by-name/nf/nf-core/default.nix

Included in my comment that you quoted.

> A distinction is made between applications and libraries, however, sometimes a package is used as both. In this case the package is added as a library to python-packages.nix and as an application to all-packages.nix. To reduce duplication the toPythonApplication can be used to convert a library to an application.
>
> The Nix expression shall use [buildPythonPackage](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function) and be called from python-packages.nix. A reference shall be created from all-packages.nix to the attribute in python-packages.nix, and the toPythonApplication shall be applied to the reference:
>
> ```
> {
>   youtube-dl = with python3Packages; toPythonApplication youtube-dl;
> }
> ```

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function-topythonapplication-function
