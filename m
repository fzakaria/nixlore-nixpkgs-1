From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowtime: fix build
Date: Thu, 21 Dec 2023 23:12:33 +0000
Message-ID: <275906.c1867039654@nixpkgs.nixlore.dev>
In-Reply-To: <275906@nixpkgs.nixlore.dev>
References: <275906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275906#issuecomment-1867039654
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dig through the original issue further, it looks like it will only breaks on machine without gstreamer.
In fact, both https://github.com/NixOS/nixpkgs/pull/272124 and https://github.com/NixOS/nixpkgs/pull/275906 *works* on my machine, tested using `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'` or `nix-build . -A flowtime`.
Not sure why this happens. However I will test this pr soon :)
