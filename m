From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 22 Jul 2024 18:38:59 +0000
Message-ID: <264126.c2243584435@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2243584435
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You wrote large (but simple) patches to fix the build of giac with C++17. I think it would be both simpler and more maintainable to tell the compiler to use an older c++ standard instead, and minimize patching. See https://github.com/NixOS/nixpkgs/pull/309356 for an example.
