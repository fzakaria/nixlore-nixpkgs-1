From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Tue, 16 Apr 2024 17:00:24 +0000
Message-ID: <303846.rc1567690886@nixpkgs.nixlore.dev>
In-Reply-To: <303846.patch.d9b487ae609a@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.patch.d9b487ae609a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1567690886
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -26,17 +26,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    doCheck = false;
>  
> -  # handheld-daemon contains a fork of the python module `hid`, so this hook
> -  # is borrowed from the `hid` derivation.
>    postPatch = ''
> +    # handheld-daemon contains a fork of the python module `hid`, so this hook
> +    # is borrowed from the `hid` derivation.
>      hidapi=${ hidapi }/lib/

Please format the whole file with `nixfmt-rfc-style`
