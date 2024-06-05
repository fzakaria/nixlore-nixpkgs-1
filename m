From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-extensions.ret-sync: init at unstable-2024-05-29
Date: Wed, 05 Jun 2024 15:08:16 +0000
Message-ID: <315672.c2150313360@nixpkgs.nixlore.dev>
In-Reply-To: <315672@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672#issuecomment-2150313360
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We expose the [`ghidra.withExtensions`](https://github.com/NixOS/nixpkgs/blob/52694a4be3f361cd7616e6641b070caed9c617d9/pkgs/tools/security/ghidra/build.nix#L216) function that builds Ghidra and all selected plugins and links them together.
The [`buildGhidraExtension`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/ghidra/build-extension.nix) also always adds me as a maintainer, so that guarantees that all new extensions will have a maintainer.
