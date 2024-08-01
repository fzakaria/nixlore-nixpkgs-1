From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: 2024.2.0 -> 2024.4.1
Date: Thu, 01 Aug 2024 02:21:56 +0000
Message-ID: <331423.c2261823565@nixpkgs.nixlore.dev>
In-Reply-To: <331423@nixpkgs.nixlore.dev>
References: <331423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331423#issuecomment-2261823565
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to link on x86_64-linux

```
/nix/store/qsx2xqqm0lp6d8hi86r4y0rz5v9m62wn-binutils-2.42/bin/ld: /nix/store/4v3yr7wvjlky4abd94p996yz7pn283c2-gflags-2.2.2/lib/libgflags.so: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
collect2: error: ld returned 1 exit status
