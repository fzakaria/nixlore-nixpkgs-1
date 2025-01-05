From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sun, 05 Jan 2025 12:47:32 +0000
Message-ID: <370992.c2571615105@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#issuecomment-2571615105
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> There were issues with darwin compilation related to `fmt`: #367960 (maybe make it darwin only?) cc @paparodeo @khaneliman

the vendored fmt was old and doesn't compile with clang-19. so the fix was to unvendor -- the issue is not with the unvedoring of a dependency,
