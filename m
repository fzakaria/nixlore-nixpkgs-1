From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardimpose: init at 0.2.1
Date: Fri, 13 Dec 2024 02:39:35 +0000
Message-ID: <363750.c2540409858@nixpkgs.nixlore.dev>
In-Reply-To: <363750@nixpkgs.nixlore.dev>
References: <363750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363750#issuecomment-2540409858
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Looking at [nixos.org/manual/nixpkgs/stable#topythonapplication-function](https://nixos.org/manual/nixpkgs/stable/#topythonapplication-function) and [nixos.org/manual/nixpkgs/stable#topythonmodule-function](https://nixos.org/manual/nixpkgs/stable/#topythonmodule-function), I think this Python module fits the description in `toPythonApplication` rather than `toPythonModule`: it's a Python application that can also be used as a library, not a package created by using `stdenv.mkDerivation`.

You are not wrong, but both should be okay-ish.

> I'm also not sure I understand what merging changes myself means: I thought the only people able to merge changes into the nixpkgs repository were people with commit privileges?

You can merge updates from r-ryantm with merge bot: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-merge-pull-requests-yourself
