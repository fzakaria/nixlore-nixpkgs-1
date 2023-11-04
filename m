From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vlang: 2023.42 -> 2023.44
Date: Sat, 04 Nov 2023 20:46:46 +0000
Message-ID: <265516.rc1382456865@nixpkgs.nixlore.dev>
In-Reply-To: <265516.rc1382455600@nixpkgs.nixlore.dev>
References: <265516@nixpkgs.nixlore.dev> <265516.rc1382455600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265516#discussion_r1382456865
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -111,7 +111,7 @@ stdenv.mkDerivation {
>      homepage = "https://vlang.io/";
>      description = "Simple, fast, safe, compiled language for developing maintainable software";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ Madouura ];
> +    maintainers = with maintainers; [ Madouura, delta231 ];

can you also squash coma removal commit with vlang: 2023.42 -> 2023.44 commit.

this is done so that all commits are always evaluatable, which helps during automatic bisecting
