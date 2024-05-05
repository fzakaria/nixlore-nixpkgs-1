From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: replace libbeidpkcs11.so with opensc-pkcs11.so library
Date: Sun, 05 May 2024 11:32:59 +0000
Message-ID: <309085.c2094769513@nixpkgs.nixlore.dev>
In-Reply-To: <309085@nixpkgs.nixlore.dev>
References: <309085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309085#issuecomment-2094769513
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue with libpcsclite_real.so.1 is causing the build of eid-mw version 5.1.16 to fail:

https://hydra.nixos.org/build/258123099/nixlog/1/tail

See also:

https://github.com/NixOS/nixpkgs/issues/309158

Should hopefully get resolved via following merge request for pcsclite:

https://github.com/NixOS/nixpkgs/pull/308884
