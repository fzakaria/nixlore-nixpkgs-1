From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Wed, 24 Jul 2024 11:16:25 +0000
Message-ID: <324471.rc1689592577@nixpkgs.nixlore.dev>
In-Reply-To: <324471.patch.91069620eaaa@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev> <324471.patch.91069620eaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#discussion_r1689592577
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/clang-4.8.patch b/pkgs/development/libraries/db/clang-4.8.patch

Maybe it would be better to split this out into a separate patch? Or at least rename this to something more generic, if it’s also tackling a modern LLVM thing and recent GCC?
