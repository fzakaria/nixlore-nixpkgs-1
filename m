From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vcfloat: fix
Date: Wed, 08 Nov 2023 05:46:12 +0000
Message-ID: <264881.c1801132094@nixpkgs.nixlore.dev>
In-Reply-To: <264881@nixpkgs.nixlore.dev>
References: <264881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264881#issuecomment-1801132094
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sourceRoot` is documented in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-sourceRoot); and `postPatch` is mentioned also: https://nixos.org/manual/nixpkgs/stable/#var-stdenv-postPatch

Note that there is a spurious pair of parentheses added in your commit.
