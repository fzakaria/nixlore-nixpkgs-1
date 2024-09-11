From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: roll forward missed patches to v3.23 and v3.24
Date: Wed, 11 Sep 2024 02:14:14 +0000
Message-ID: <341133.c2342477859@nixpkgs.nixlore.dev>
In-Reply-To: <341133@nixpkgs.nixlore.dev>
References: <341133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341133#issuecomment-2342477859
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sweet, this looks good. CC @NixOS/flutter, we should probably work on improving the patch system so we don't have to copy a bunch of patches. Maybe something similar to `getVersionFile` which I implemented in LLVM?
