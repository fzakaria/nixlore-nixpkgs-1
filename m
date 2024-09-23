From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Mon, 23 Sep 2024 19:36:53 +0000
Message-ID: <330048.c2369201410@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#issuecomment-2369201410
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, now how should we rule out that it's our stuff causing this problem? Should we drop the patch and just try adding the no dynamic linker flag to the ldflags?
