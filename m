From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: Use FreeBSD headers during noLibc build
Date: Mon, 23 Sep 2024 09:31:34 +0000
Message-ID: <335703.c2367681491@nixpkgs.nixlore.dev>
In-Reply-To: <335703@nixpkgs.nixlore.dev>
References: <335703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335703#issuecomment-2367681491
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhelmot this commit actually creates an infinite recursion for when cross compiling to freebsd.
