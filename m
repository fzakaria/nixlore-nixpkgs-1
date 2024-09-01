From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.62.1 -> 1.66.1
Date: Sun, 01 Sep 2024 20:57:59 +0000
Message-ID: <338875.c2323494617@nixpkgs.nixlore.dev>
In-Reply-To: <338875@nixpkgs.nixlore.dev>
References: <338875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338875#issuecomment-2323494617
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the two lines mentioned in https://github.com/grpc/grpc/issues/36654#issuecomment-2228569158 added to the toplevel `CMakeLists.txt` fix build on macos 12 x86_64.

Whether it's preferred to use a patch to add them, append them using `cat` or whatever is up you and/or the maintainers.
