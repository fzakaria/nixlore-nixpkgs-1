From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlamorousToolkit does not work with the recent image
Date: Wed, 04 Sep 2024 08:12:37 +0000
Message-ID: <339328.c2328203987@nixpkgs.nixlore.dev>
In-Reply-To: <339328@nixpkgs.nixlore.dev>
References: <339328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339328#issuecomment-2328203987
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right... recent versions of `patchelf`, i.e. 0.12 and later, fail on the GT VM executable, see https://github.com/NixOS/patchelf/issues/546 .

If I can figure out how to use `patchelf` 0.11 in the [derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/glamoroustoolkit/default.nix) I'll be able to update the build.  Any hints appreciated :-)
