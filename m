From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Sun, 25 Aug 2024 19:06:28 +0000
Message-ID: <336550.c2308960286@nixpkgs.nixlore.dev>
In-Reply-To: <336550@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#issuecomment-2308960286
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One possibility is adding an enableDebuginfod feature flag that defaults to !stdenv.isDarwin, then you can enable it for your use case with an override. That won’t affect the LLVM in the stdenv, so it can use curl as necessary.

I suppose doing this means I'll need to compile LLVM locally to enable that flag instead of relying on the binary caches though. That's not ideal, but I guess that's as good as it can get for now.
