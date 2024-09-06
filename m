From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clean up cross bootstrapping, take 2
Date: Fri, 06 Sep 2024 14:17:09 +0000
Message-ID: <321525.rc1747202910@nixpkgs.nixlore.dev>
In-Reply-To: <321525.rc1744314716@nixpkgs.nixlore.dev>
References: <321525@nixpkgs.nixlore.dev> <321525.rc1744314716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321525#discussion_r1747202910
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -10,15 +10,15 @@
>  , stdenvNoCC
>  , runtimeShell
>  , bintools ? null, libc ? null, coreutils ? null, gnugrep ? null
> -, netbsd ? null, netbsdCross ? null

Nah the NetBSD stuff is still too new and experimental to worry about that.
