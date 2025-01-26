From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.18.1 -> 0.21.0
Date: Sun, 26 Jan 2025 05:39:17 +0000
Message-ID: <374710.c2614221566@nixpkgs.nixlore.dev>
In-Reply-To: <374710@nixpkgs.nixlore.dev>
References: <374710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374710#issuecomment-2614221566
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some number of these failures I think result from clang 19 not being able to compile isa-l. I submitted a fix for clang 20 here: https://github.com/llvm/llvm-project/issues/124427. I've also got these fixes in progress: https://github.com/NixOS/nixpkgs/pull/376876 and https://github.com/NixOS/nixpkgs/pull/376880. They don't seem related to thrift - but I think they will make the nixpkgs-review report look a little more tractable.
