From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Mon, 08 Apr 2024 01:09:10 +0000
Message-ID: <283989.c2041692160@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-2041692160
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The darwin ones should build fine, they were failing on ofborg due to timeout.

That's great.

> The Linux one is not working yet, it builds but still has some include path issues to resolve.

Well, we should get those fixed then heh. I'm hoping we can get this merged since it's one of the things I would like to see before LLVM 19 is released. From the looks of it, LLVM 19 will be coming out in July but no rush.
