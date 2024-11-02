From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: set default_both_libraries for meson in makeStaticLibrary
Date: Sat, 02 Nov 2024 13:33:23 +0000
Message-ID: <352934.c2452991980@nixpkgs.nixlore.dev>
In-Reply-To: <352934@nixpkgs.nixlore.dev>
References: <352934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352934#issuecomment-2452991980
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this didn't solve the build error.

I suspect that it is actually being caused by `pkg.generate(both_libraries(...))` not respecting the default mode, but I can't know if this patch is also required to make it work correctly.

So at this point I don't have an example package that I can test with, should I turn this into a draft until such a test-case can be found?
