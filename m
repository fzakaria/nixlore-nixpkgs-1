From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yutto: 2.0.0-beta.43 -> 2.0.0-rc.4
Date: Wed, 16 Oct 2024 11:56:33 +0000
Message-ID: <348106.c2416601760@nixpkgs.nixlore.dev>
In-Reply-To: <348106@nixpkgs.nixlore.dev>
References: <348106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348106#issuecomment-2416601760
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be broken on darwin since  2024-09-28 : https://hydra.nixos.org/build/274997337 because of  biliass:
```
error: linking with `/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
[…]
  = note: ld: library not found for -liconv
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
