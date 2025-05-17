From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xalanc: fix Clang 19 and GCC 15 compat
Date: Sat, 17 May 2025 11:14:38 +0000
Message-ID: <407880.c2888305322@nixpkgs.nixlore.dev>
In-Reply-To: <407880@nixpkgs.nixlore.dev>
References: <407880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407880#issuecomment-2888305322
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`brewtarget` and `shibboleth-sp` (two of the dependants of xalan-c) are still failing on darwin after this, but unrelated to the xalan-c fix itself (`brewtarget` is missing Qt headers, `shibboleth-sp` has a remaining LLVM 19 incompatibility).
