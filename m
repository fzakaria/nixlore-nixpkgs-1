From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: added fix for kernel version 6.12
Date: Thu, 31 Oct 2024 22:00:19 +0000
Message-ID: <347471.c2450882138@nixpkgs.nixlore.dev>
In-Reply-To: <347471@nixpkgs.nixlore.dev>
References: <347471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347471#issuecomment-2450882138
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But when you are using linuxPackages_testing. Xone is not building.

It's building fine for me :O

I think we might need a conditional to let older kernels build with this. Lemme see if I can get it working
