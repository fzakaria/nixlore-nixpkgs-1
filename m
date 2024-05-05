From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loading "libpcsclite_real.so.1" failed: Seems to affect sudo and polkit in GNome
Date: Sun, 05 May 2024 11:29:02 +0000
Message-ID: <309158.c2094768200@nixpkgs.nixlore.dev>
In-Reply-To: <309158@nixpkgs.nixlore.dev>
References: <309158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309158#issuecomment-2094768200
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue with libpcsclite_real.so.1 is also causing the build of eid-mw version 5.1.16 to fail:

https://hydra.nixos.org/build/258123099/nixlog/1/tail

Should hopefully get resolved via following merge request for pcsclite:

https://github.com/NixOS/nixpkgs/pull/308884
