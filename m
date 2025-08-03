From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc13: 13.3.0 -> 13.4.0
Date: Sun, 03 Aug 2025 07:41:57 +0000
Message-ID: <414678.c3148115821@nixpkgs.nixlore.dev>
In-Reply-To: <414678@nixpkgs.nixlore.dev>
References: <414678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414678#issuecomment-3148115821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, now `gcc13.cc` fails the same as on nixpkgs master for me on aarch64-darwin:
https://hydra.nixos.org/build/303519067

EDIT: uh, let me squash the patch-dropping, as it confused the CI.
