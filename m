From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift (now zig)
Date: Wed, 06 Nov 2024 07:08:29 +0000
Message-ID: <353261.c2458864892@nixpkgs.nixlore.dev>
In-Reply-To: <353261@nixpkgs.nixlore.dev>
References: <353261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353261#issuecomment-2458864892
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy With the recent changes, I was able to compile `swift` locally without any issues! Trying to use `swiftc` in a derivation however leads to the following error (on `x86_64-darwin`):

`/nix/store/d2jm2gdf5qmyfbqk579f7h65sbi497sr-clang-wrapper-16.0.6/resource-root/include/emmintrin.h:47:9: error: __bf16 is not supported on this target`

Should I open a new issue for this error or is this to be expected currently? BWT: Thanks for all the great work that went into the new Apple SDK pattern 😄
