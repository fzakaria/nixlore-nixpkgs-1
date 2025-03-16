From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Sun, 16 Mar 2025 00:23:28 +0000
Message-ID: <389036.c2727081824@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2727081824
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

localy rebuild master branch mapclassify on my m2-mini aarch64-darwin platform also fails the test as the same of that openmpi branch outputs. This might be related to subtle cpu ISA related diffs of m2 and that of nixos hydra.

note: momepy depend on inequality  and inequality  depend on mapclassify.
