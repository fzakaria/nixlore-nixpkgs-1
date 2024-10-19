From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.cc-wrapper: Run with an empty path
Date: Sat, 19 Oct 2024 15:33:06 +0000
Message-ID: <349585.c2423970383@nixpkgs.nixlore.dev>
In-Reply-To: <349585@nixpkgs.nixlore.dev>
References: <349585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349585#issuecomment-2423970383
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang tests fail with `/nix/store/0d4v40m12wiplmphh3sh51prkhva2l3g-clang-wrapper-19.1.1/bin/cc: line 254: mktemp: No such file or directory` 
https://github.com/NixOS/nixpkgs/pull/349589 will fix them
