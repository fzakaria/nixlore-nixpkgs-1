From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 01:57:02 +0000
Message-ID: <307880.r2161752020@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#pullrequestreview-2161752020
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok -- sorry for the delay. i started checking the stuff in the meson for cctools then decided to write a parser in ocaml for th pbjproj files except i need to learn ocaml so it's taking a little longer than expected.

anyway. for cctools, i noted a few things in the meson file but it is not exhaustive as i didn't check everything against the pbxproj file. it seems like `-std=gnu11` is missing but if the compile isn't failing i guess it doesn't really matter.

so i say cctools is basically done.

looked at availability versions python patch. looks like there might be one missing return noted inline and a nit (can ignore) noted on the patch.

libtapi looks superficially fine.

changes to bootstrap stages and work around for ld in bootstrap tools looks superficially fine to me.

updating binutils to use new linker looks good.

the files under apple-source-releases and haskell stuff i'll leave to someone who knows darwin and haskell
