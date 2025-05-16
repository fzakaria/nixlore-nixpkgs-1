From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickbms: 0.11.0 -> 0.12.0
Date: Fri, 16 May 2025 19:40:44 +0000
Message-ID: <407585.c2887540811@nixpkgs.nixlore.dev>
In-Reply-To: <407585@nixpkgs.nixlore.dev>
References: <407585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407585#issuecomment-2887540811
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `0001-fix-compile` patch is the patch from arch, with a small fix to make it apply (for some reason their patch wants to modify `Makefile.orig`, which fails because the file doesn't exist) and with a small addition to fix another compile error (buggy feature detection)

If you are talking about the second patch regarding formats, it's only about a "small" hardening issue but if you think it's of value I'll add it.
