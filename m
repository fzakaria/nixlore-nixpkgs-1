From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Swift: remove dtzwill and create team
Date: Wed, 17 Jul 2024 17:32:30 +0000
Message-ID: <327960.rc1681441240@nixpkgs.nixlore.dev>
In-Reply-To: <327960.patch.7246208bc794@nixpkgs.nixlore.dev>
References: <327960@nixpkgs.nixlore.dev> <327960.patch.7246208bc794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327960#discussion_r1681441240
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -702,7 +702,7 @@ in stdenv.mkDerivation {
>    meta = {
>      description = "Swift Programming Language";
>      homepage = "https://github.com/apple/swift";
> -    maintainers = with lib.maintainers; [ dtzWill trepetti dduan trundle stephank ];
> +    maintainers = lib.teams.swift.members ++ (with lib.maintainers; [ ]);

```suggestion
    maintainers = lib.teams.swift.members;
```
