From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Fri, 26 Jul 2024 15:20:09 +0000
Message-ID: <324471.rc1693247843@nixpkgs.nixlore.dev>
In-Reply-To: <324471.rc1689592577@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev> <324471.rc1689592577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#discussion_r1693247843
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/clang-4.8.patch b/pkgs/development/libraries/db/clang-4.8.patch

Ah, sorry, I misinterpreted what the 4.8 was referring to. Something like `db-4.8-modern-compilers` or your `autoconf-modernization` suggestion or whatever seem fine to me.
