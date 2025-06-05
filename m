From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Thu, 05 Jun 2025 19:46:14 +0000
Message-ID: <413822.c2945909380@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2945909380
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the filesystem you are using. Can you have a try to build otb locally via `nix build github:NixOS/nixpkgs/nixos-25.05#otb --rebuild`

I use ext4 and honestly I can't build otb on any of my machines and I couldn't understand why. When I saw [successful hydra builds](https://hydra.nixos.org/job/nixpkgs/trunk/otb.x86_64-linux/all) after https://github.com/NixOS/nixpkgs/pull/413931 was merged I decided to close this issue.

> This bug is related to File listing order differences across filesystems, see [#410844 (comment)](https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2929617492)

Great job and big thanks for investigation. Now I understand where the issue really is.
