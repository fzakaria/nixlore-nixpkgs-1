From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide/nixos: remove `with lib;` part 12
Date: Wed, 01 Jan 2025 07:22:52 +0000
Message-ID: <369419.c2566886702@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419#issuecomment-2566886702
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that hydra diff contains multiple of these "remove `with lib;`" pull requests, e.g. `nixosTests.tor` was broken by another one.
