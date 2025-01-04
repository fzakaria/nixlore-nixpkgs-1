From: "DanielIndictor" <DanielIndictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Sat, 04 Jan 2025 00:22:05 +0000
Message-ID: <302959.c2569958801@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#issuecomment-2569958801
X-GitHub-Login: DanielIndictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks fine by me, if we want to test it with some actual ethercat devices I can do that but that will take a little while.

I was able to communicate with real Ethercat devices (specifically, using the `libethercat` userspace driver as well as the `ethercat` terminal program) using this PR. I used it to blink the outputs of a Beckhoff EL2001 and read PDO/SDO information of a Beckhoff EL2001, Beckhoff EK1100, and ClearPath-EC motor. If you just needed a third party confirmation of this PR's functionality, I hope my testimony can suffice.
