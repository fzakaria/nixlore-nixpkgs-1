From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 14:34:24 +0000
Message-ID: <271166.rc1410760312@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410604099@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410604099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1410760312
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

I understand your opinion and I disagree with it. As there is no contributing stipulation that governs where buildInputs is, I consider it resolved.
