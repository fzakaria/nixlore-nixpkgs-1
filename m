From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 10 Dec 2023 12:19:53 +0000
Message-ID: <271071.rc1421740119@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1421732795@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1421732795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1421740119
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -233,7 +232,7 @@ in runCommandLocal name {
>      '';
>      inherit args fhsenv;
>    };
> -} ''
> +}) ''
>    mkdir -p $out/bin
>    ln -s ${bin} $out/bin/${pname}

Great. With https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1412737161 answered the fix becomes quite simple, please view 49ea55661e278c5fa6d05e86ba2cdb9a1ef0a94f
