From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Mon, 04 Dec 2023 21:47:21 +0000
Message-ID: <271166.rc1414545701@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410604099@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410604099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1414545701
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgfutils/default.nix b/pkgs/games/sgfutils/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, imagemagick
> +, makeFontsConf
> +}:
> +stdenv.mkDerivation
> +{
> +  pname = "sgfutils";
> +  version = "unstable-2017-11-27";
> +  buildInputs = [ openssl makeWrapper ] ++ lib.optionals stdenv.isDarwin [ iconv ];

Certainly. I believe there's something to say for the role of maintainers though. It's a stylistic difference that is very likely to only matter to the person maintaining the package (me). To unresolve my decision and assert dominance over this insubstantive matter is quite petty and unproductive. But I'm down to make people happy.
