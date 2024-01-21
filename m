From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccemux: mark broken (download fails hash validation)
Date: Sun, 21 Jan 2024 20:08:05 +0000
Message-ID: <272193.rc1461096070@nixpkgs.nixlore.dev>
In-Reply-To: <272193.rc1415150587@nixpkgs.nixlore.dev>
References: <272193@nixpkgs.nixlore.dev> <272193.rc1415150587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272193#discussion_r1461096070
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ccemux/default.nix b/pkgs/applications/emulators/ccemux/default.nix
> @@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
>      license = licenses.mit;
>      maintainers = with maintainers; [ CrazedProgrammer viluon ];
> +    broken = true; # download of CCEmuX-cct.jar fails hash validation

Nah, see CCEmuX/CCEmuX#167. Thanks @kirillrdy for the mention.
