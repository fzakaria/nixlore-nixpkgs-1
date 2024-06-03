From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: enable Clang-based builds of jdk{11,17,19,20,21,22}
Date: Mon, 03 Jun 2024 15:06:23 +0000
Message-ID: <316300.c2145441069@nixpkgs.nixlore.dev>
In-Reply-To: <316300@nixpkgs.nixlore.dev>
References: <316300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316300#issuecomment-2145441069
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in the caveats section, OpenJDK 11 can be built with older Clang releases only. I managed to compile it without errors with Clang/LLVM 12.

I didn't see any failure with OpenJDK 19. I will re-run the build and see where the problem lies.
