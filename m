From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: keep *.dtsi in dev output
Date: Thu, 13 Feb 2025 08:58:02 +0000
Message-ID: <379794.c2655932841@nixpkgs.nixlore.dev>
In-Reply-To: <379794@nixpkgs.nixlore.dev>
References: <379794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379794#issuecomment-2655932841
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the *.dtsi files can also be found under scripts/dtc/include-prefixes/ , but they are symlink to *.dtsi files under $buildRoot/arch/$linuxArch/boot/dts,
if the source is not kept, symlink will be deleted.
