From: "tsssni" <tsssni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: pbrt-4
Date: Tue, 08 Jul 2025 12:15:20 +0000
Message-ID: <422773.c3048684269@nixpkgs.nixlore.dev>
In-Reply-To: <422773@nixpkgs.nixlore.dev>
References: <422773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422773#issuecomment-3048684269
X-GitHub-Login: tsssni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CMake Error at src/ext/CMakeLists.txt:85 (set_property):
  set_property could not find TARGET cctest.  Perhaps it has not yet been
  created.

I also encountered the issue on darwin, `-DBUILD_TESTING=ON` works.
