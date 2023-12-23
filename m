From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: allow overriding clang
Date: Sat, 23 Dec 2023 22:59:31 +0000
Message-ID: <276390.c1868384863@nixpkgs.nixlore.dev>
In-Reply-To: <276390@nixpkgs.nixlore.dev>
References: <276390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276390#issuecomment-1868384863
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you test this on darwin? I have vague memories of this platform being quite sensitive to using a different version of llvm because the whole stdenv uses llvm.

In that case they'll have to use the correct stdenv aswell, like `llvmPackages_15.stdenv`.
In any case, I don't know of a better way than what I did, but I'm up for any suggestions.
