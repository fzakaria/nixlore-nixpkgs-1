From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: allow overriding clang
Date: Sat, 23 Dec 2023 22:50:26 +0000
Message-ID: <276390.c1868383728@nixpkgs.nixlore.dev>
In-Reply-To: <276390@nixpkgs.nixlore.dev>
References: <276390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276390#issuecomment-1868383728
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you test this on darwin? I have vague memories of this platform being quite sensitive to using a different version of llvm because the whole stdenv uses llvm.
