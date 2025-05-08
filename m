From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: fix tests on zfs
Date: Thu, 08 May 2025 17:32:15 +0000
Message-ID: <404279.c2863786852@nixpkgs.nixlore.dev>
In-Reply-To: <404279@nixpkgs.nixlore.dev>
References: <404279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404279#issuecomment-2863786852
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure isn't inherently related to LLVM, I managed to get the failure with `nix build github:NixOS/nixpkgs#cryptsetup --rebuild`
