From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.62.1 -> 1.66.1
Date: Mon, 02 Sep 2024 13:42:52 +0000
Message-ID: <338875.c2324794038@nixpkgs.nixlore.dev>
In-Reply-To: <338875@nixpkgs.nixlore.dev>
References: <338875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338875#issuecomment-2324794038
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm the two lines mentioned in [grpc/grpc#36654 (comment)](https://github.com/grpc/grpc/issues/36654#issuecomment-2228569158) added to the toplevel `CMakeLists.txt` fix build on macos 12 x86_64.

Build on `x86_64-darwin` fails now due to timeout. Not sure what to do about it...
