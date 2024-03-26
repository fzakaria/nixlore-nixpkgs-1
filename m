From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: Use `genericBuild` or `runPhase` to run phases manually whenever appropriate
Date: Tue, 26 Mar 2024 13:40:18 +0000
Message-ID: <299045.c2020460191@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045#issuecomment-2020460191
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build wineWow64Packages.full wineWowPackages.full
@ofborg build k2pdfopt
@ofborg build mercurial mercurial.tests
@ofborg build tlaplusToolbox
@ofborg build avidemux
@ofborg build swift
@ofborg build haskellPackages.std
@ofborg build acl2
@ofborg build boringssl
@ofborg build gobject-introspection-unwrapped gobject-introspection
@ofborg build libfprint
@ofborg build godot3-mono.make-deps
@ofborg build xcbuild
@ofborg build adom
@ofborg build megacli
