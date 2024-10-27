From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: Drop CLANG_DEFAULT_CXX_STDLIB
Date: Sun, 27 Oct 2024 19:08:49 +0000
Message-ID: <351685.c2440140319@nixpkgs.nixlore.dev>
In-Reply-To: <351685@nixpkgs.nixlore.dev>
References: <351685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351685#issuecomment-2440140319
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is better handled in the cc-wrapper, and makes it possible to avoid rebuilding clang in some scenarios.

it is not obvious to me how it helps rebuilding clang. what scenarios does this cause additional rebuilds? I'd think that dropping the cc-wrapper duplicate would be preferable over dropping properly setting the default at compile time.
