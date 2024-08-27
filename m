From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Tue, 27 Aug 2024 15:47:05 +0000
Message-ID: <337288.c2312925870@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312925870
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that with an rpath of `CMAKE_INSTALL_FULL_LIBDIR`, the package successfully compiles for Linux and MacOS:

- [x86_64-linux](https://github.com/eljamm/nix-rust-debug-info/actions/runs/10581411632/job/29318613168)
- [x86_64-darwin](https://github.com/eljamm/nix-rust-debug-info/actions/runs/10581411632/job/29318613535)
