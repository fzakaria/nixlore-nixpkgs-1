From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: allow overriding clang
Date: Sun, 24 Dec 2023 08:59:39 +0000
Message-ID: <276390.c1868467292@nixpkgs.nixlore.dev>
In-Reply-To: <276390@nixpkgs.nixlore.dev>
References: <276390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276390#issuecomment-1868467292
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you test this on darwin? I have vague memories of this platform being quite sensitive to using a different version of llvm because the whole stdenv uses llvm.

Ah, now I see that OfBorg is throwing an error for darwin, I missed that darwin also separately uses `build-support/rust/hooks`.

Will do some more research, then
