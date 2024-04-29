From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.dulwich: 0.21.7 -> 0.22.1
Date: Mon, 29 Apr 2024 07:26:33 +0000
Message-ID: <306291.c2082050388@nixpkgs.nixlore.dev>
In-Reply-To: <306291@nixpkgs.nixlore.dev>
References: <306291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306291#issuecomment-2082050388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see Nix falling apart, but that's discussed elsewhere: https://discourse.nixos.org/t/nixos-is-not-dying-please-dont-spread-fear-actively/44310

Back to technical: in the staging-next branch (#306080) the 0.21.7 version is [failing a test](https://hydra.nixos.org/build/257960612/nixlog/1/tail), probably due to some other `python3Packages.*` updates.  So some change will be needed there soon, perhaps an update.  (I hoped to merge staging-next into master within a couple days.)
