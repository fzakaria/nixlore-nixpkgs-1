From: "dkorpel" <dkorpel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dmd
Date: Sun, 27 Oct 2024 23:09:24 +0000
Message-ID: <350898.c2440211406@nixpkgs.nixlore.dev>
In-Reply-To: <350898@nixpkgs.nixlore.dev>
References: <350898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350898#issuecomment-2440211406
X-GitHub-Login: dkorpel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but we need to fix this at upstream by instructing the linker in the testsuite mode to not demangle the symbols.

That has been done already: https://github.com/dlang/dmd/pull/16833

Although honestly, I still think it's a bad test. DMD shouldn't be testing against linker output which depends on the environment.
