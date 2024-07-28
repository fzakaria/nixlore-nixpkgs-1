From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh: system fails to boot if `flake` is not set/set to a wrong value
Date: Sun, 28 Jul 2024 07:12:58 +0000
Message-ID: <330571.c2254371731@nixpkgs.nixlore.dev>
In-Reply-To: <330571@nixpkgs.nixlore.dev>
References: <330571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330571#issuecomment-2254371731
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to reproduce the issue to provide "clean" logs i noticed that i can't reproduce it now from my working system.

I had several issues yesterday while synching my desktop pc from my laptop including changes to the system etc. and that must have played a part. The problems were finally gone after i set the `flake` value in `configuration.nix` again  but apparently that was just a part of it.

I'm closing this issue as i can't reproduce it now, sorry.
