From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wolfram
Date: Tue, 08 Oct 2024 04:51:52 +0000
Message-ID: <347090.c2398831329@nixpkgs.nixlore.dev>
In-Reply-To: <347090@nixpkgs.nixlore.dev>
References: <347090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347090#issuecomment-2398831329
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I think the correct thing to do is to simply use an alias. We do have support for this `Wolfram_14.1.0_LINUX.sh`:

https://github.com/NixOS/nixpkgs/blob/5509aba82576ed57b1d2f7dca30e9e02637d329f/pkgs/applications/science/math/mathematica/versions.nix#L10-L16

cc @herberteuler @rafaelrc7 @chewblacka

I personally think that this new name isn't yet so widely used that it justifies even an alias. Even in the website it is still named in some places as "Mathematica". Perhaps in a year or so from now?
