From: "Delta456" <Delta456@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vlang: 2023.42 -> 2023.44
Date: Sat, 04 Nov 2023 21:01:07 +0000
Message-ID: <265516.rc1382458233@nixpkgs.nixlore.dev>
In-Reply-To: <265516.rc1382455600@nixpkgs.nixlore.dev>
References: <265516@nixpkgs.nixlore.dev> <265516.rc1382455600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265516#discussion_r1382458233
X-GitHub-Login: Delta456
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

I by-mistake squashed with the `maintainer-list` commit :sweat_smile: I hope that will work...
