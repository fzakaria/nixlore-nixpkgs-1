From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Wed, 31 Jul 2024 16:49:33 +0000
Message-ID: <326368.rc1698821250@nixpkgs.nixlore.dev>
In-Reply-To: <326368.rc1674757660@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev> <326368.rc1674757660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#discussion_r1698821250
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -99,6 +99,6 @@ buildPythonApplication rec {
>      license = licenses.gpl3Only;
>      maintainers = [ ];
>      mainProgram = "cobang";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

Thanks @superherointj, for noticing that I forgot a `s` in `platform` to should have been fixed
