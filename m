From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Sun, 18 May 2025 18:54:26 +0000
Message-ID: <392673.c2889152170@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2889152170
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max06 just to clarify, you are building from x86_64, correct? If I try to build on aarch64 like OP I get the same error which is not related to https://github.com/NixOS/nixpkgs/pull/402027 AFAICT.
