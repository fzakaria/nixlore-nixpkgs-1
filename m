From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Tue, 16 Apr 2024 17:50:48 +0000
Message-ID: <303846.rc1567746198@nixpkgs.nixlore.dev>
In-Reply-To: <303846.rc1567690886@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.rc1567690886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1567746198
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

> Is nixpkgs-fmt not developed anymore?

Maybe not? But nixfmt has been ratified as the official formatter for nixpkgs: https://github.com/NixOS/rfcs/pull/166.
