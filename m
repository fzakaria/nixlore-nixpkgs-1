From: "Schmiddiii" <Schmiddiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dool: fix plugins not usable
Date: Sat, 26 Oct 2024 11:24:41 +0000
Message-ID: <350267.rc1817820528@nixpkgs.nixlore.dev>
In-Reply-To: <350267.rc1817770419@nixpkgs.nixlore.dev>
References: <350267@nixpkgs.nixlore.dev> <350267.rc1817770419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350267#discussion_r1817820528
X-GitHub-Login: Schmiddiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dool/default.nix b/pkgs/tools/system/dool/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace dool \
>        --replace \

I have applied your suggestion, thanks for the review.
