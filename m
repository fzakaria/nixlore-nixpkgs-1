From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.IOPty: upgrade to 1.20
Date: Tue, 31 Dec 2024 18:19:12 +0000
Message-ID: <369330.rc1900224652@nixpkgs.nixlore.dev>
In-Reply-To: <369330.patch.6233b058d803@nixpkgs.nixlore.dev>
References: <369330@nixpkgs.nixlore.dev> <369330.patch.6233b058d803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369330#discussion_r1900224652
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex/package.nix b/pkgs/by-name/re/rex/package.nix
> @@ -70,7 +70,7 @@ perlPackages.buildPerlPackage rec {
>      FileLibMagic
>      HashMerge
>      HTTPMessage
> -    IOPty

Not sure if this should be changed. The rex source points to IO::Pty: https://github.com/RexOps/Rex/blob/master/t/os_dependencies.t#L14
