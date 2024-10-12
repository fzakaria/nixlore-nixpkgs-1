From: "pxseu" <pxseu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Sat, 12 Oct 2024 20:31:11 +0000
Message-ID: <341087.c2408692440@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2408692440
X-GitHub-Login: pxseu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy configure runs `clang -target i686-unknown-none -x c -c - -o /dev/null`
and it errors out with `limine> clang: error: unsupported option '-arch' for target 'i686-unknown-none'`

I don't have time rn to dig deeper but I think wrapper for clang is adding some colliding args?
