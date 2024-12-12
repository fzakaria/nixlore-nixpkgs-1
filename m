From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardimpose: init at 0.2.1
Date: Thu, 12 Dec 2024 15:20:00 +0000
Message-ID: <363750.c2539263035@nixpkgs.nixlore.dev>
In-Reply-To: <363750@nixpkgs.nixlore.dev>
References: <363750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363750#issuecomment-2539263035
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tip: if you use `toPythonModule` instead, you can merge updates yourself.

@Aleksanaa I'm not sure I understand.

Looking at https://nixos.org/manual/nixpkgs/stable/#topythonapplication-function and https://nixos.org/manual/nixpkgs/stable/#topythonmodule-function, I think this Python module fits the description in `toPythonApplication` rather than `toPythonModule`: it's a Python application that can also be used as a library, not a package created by using `stdenv.mkDerivation`. 

I'm also not sure I understand what merging changes myself means: I thought the only people able to merge changes into the nixpkgs repository were people with commit privileges?

(I could well be missing something obvious here: I've been a package maintainer for Cygwin for a long time, but the package maintenance model there works very differently, and I'm also fairly new to using Nix/Nixpkgs/NixOS...)
