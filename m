From: "martinjlowm" <martinjlowm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: add giflib build dependency
Date: Mon, 18 Mar 2024 07:06:20 +0000
Message-ID: <296681.c2003065588@nixpkgs.nixlore.dev>
In-Reply-To: <296681@nixpkgs.nixlore.dev>
References: <296681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296681#issuecomment-2003065588
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, I believe I've confirmed that Bruno makes no use of Canvas being built with optional `giflib` support, so we are really talking about a bug (from the perspective of Nix) with how the Canvas NodeJS library determines whether that library should be used or not. The Canvas tool forces any downstream project to build their distributions in isolated environments or else risk their own developer machine polluting the native compilation of the canvas library.

I totally agree. Good conversation nonetheless for future reference. I'll go ahead and close this one.
