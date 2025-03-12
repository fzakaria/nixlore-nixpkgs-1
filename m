From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0->5.2.1
Date: Wed, 12 Mar 2025 03:36:29 +0000
Message-ID: <388704.c2716333622@nixpkgs.nixlore.dev>
In-Reply-To: <388704@nixpkgs.nixlore.dev>
References: <388704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388704#issuecomment-2716333622
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only labplot, jaxopt, blackjax, bambi has cache on cache.nixos.org

while I can build labplot on this metis branch.

jaxopt and downstream blackjax bambi failed due to some numerical assertion failure.
while nix `build nixpkgs#python313Packages.jaxopt --rebuild` still failed on my machine,
possibly caused by unsupported "AVX2" "AVX512" architecture

In summary, this commit will not broke the build of any packages on x86_64-linux system.
Still, the functionality need to be tested.
