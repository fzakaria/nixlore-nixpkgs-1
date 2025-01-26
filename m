From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: fix undefined reference in version script with llvm bintools
Date: Sun, 26 Jan 2025 01:57:56 +0000
Message-ID: <374721.c2614169952@nixpkgs.nixlore.dev>
In-Reply-To: <374721@nixpkgs.nixlore.dev>
References: <374721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374721#issuecomment-2614169952
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it builds now. I had to have it do `-Wl,--undefined-version`
