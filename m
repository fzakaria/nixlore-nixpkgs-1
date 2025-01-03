From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mypaint
Date: Fri, 03 Jan 2025 00:27:41 +0000
Message-ID: <348748.c2568554893@nixpkgs.nixlore.dev>
In-Reply-To: <348748@nixpkgs.nixlore.dev>
References: <348748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348748#issuecomment-2568554893
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPythonPackage` translates `doCheck` to `doInstallCheck` before passing it to `stdenv.mkDerivation` so you need to use the latter in `overrideAttrs`.
