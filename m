From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Tue, 13 May 2025 16:58:14 +0000
Message-ID: <402079.c2877300357@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2877300357
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build for x86_64 begin to fail 7 of May (x86_64_darwin only) https://hydra.nixos.org/build/296657221
It seems it's a new regression (

@kalbasit it seems aarch64 build is ok https://hydra.nixos.org/build/296975041
fail only for x86_64 and still fail, so we don't have the fix now or new regression is appeared

https://github.com/user-attachments/assets/1d4f9477-483a-4a21-98d4-c86fffd643ba
