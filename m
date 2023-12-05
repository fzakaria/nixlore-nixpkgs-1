From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccemux: mark broken (download fails hash validation)
Date: Tue, 05 Dec 2023 08:46:56 +0000
Message-ID: <272193.rc1415150587@nixpkgs.nixlore.dev>
In-Reply-To: <272193.patch.7c16ebe6fd7b@nixpkgs.nixlore.dev>
References: <272193@nixpkgs.nixlore.dev> <272193.patch.7c16ebe6fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272193#discussion_r1415150587
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ccemux/default.nix b/pkgs/applications/emulators/ccemux/default.nix
> @@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
>      license = licenses.mit;
>      maintainers = with maintainers; [ CrazedProgrammer viluon ];
> +    broken = true; # download of CCEmuX-cct.jar fails hash validation

can we update hash ?
