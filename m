From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing: fix network module
Date: Sun, 08 Jun 2025 17:46:25 +0000
Message-ID: <414953.c2954196892@nixpkgs.nixlore.dev>
In-Reply-To: <414953@nixpkgs.nixlore.dev>
References: <414953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414953#issuecomment-2954196892
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this fixing PR broke another test blocking `nixos-unstable*`.
`nixosTests.nfs4.kerberos`, e.g. see
https://hydra.nixos.org/build/299603519
