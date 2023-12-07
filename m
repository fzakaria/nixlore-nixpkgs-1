From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pcsclite: 1.9.5 -> 2.0.1
Date: Thu, 07 Dec 2023 17:18:36 +0000
Message-ID: <272529.rc1419323192@nixpkgs.nixlore.dev>
In-Reply-To: <272529.patch.56603eb6ae5a@nixpkgs.nixlore.dev>
References: <272529@nixpkgs.nixlore.dev> <272529.patch.56603eb6ae5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272529#discussion_r1419323192
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -43,11 +42,9 @@ stdenv.mkDerivation rec {
>      "--with-systemdsystemunitdir=${placeholder "bin"}/lib/systemd/system"
>    ];
>  
> -  postConfigure = ''
> -    sed -i -re '/^#define *PCSCLITE_HP_DROPDIR */ {

Note for reviewers: removed because can be adjusted upstream since 2.x, see https://salsa.debian.org/rousseau/PCSC/-/blob/master/ChangeLog#L15
