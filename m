From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Tue, 08 Oct 2024 21:07:10 +0000
Message-ID: <334243.c2400822453@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2400822453
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bmanuel i have a working patch for the vendor dependency inside the project (without needed for sw_vers anymore)

Here's the flake
https://github.com/alexandru0-dev/kanata-flake

I still need to test it with the rewrite of the SDKs as I cannot build it cause of rust default Darwin SDKs (on x86_64) but it should work on arm
If I remember correctly you're on Arm
If so, could you do a quick build?
