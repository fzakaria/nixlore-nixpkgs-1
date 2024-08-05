From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix building with llvm
Date: Mon, 05 Aug 2024 04:51:12 +0000
Message-ID: <330785.c2268168270@nixpkgs.nixlore.dev>
In-Reply-To: <330785@nixpkgs.nixlore.dev>
References: <330785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330785#issuecomment-2268168270
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased just to ensure this works against the glslang PR since that was merged.

@ofborg build pkgsLLVM.mesa
