From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: fix typos around "compatible" and "compatibility"
Date: Wed, 03 Apr 2024 00:43:36 +0000
Message-ID: <301066.c2033344796@nixpkgs.nixlore.dev>
In-Reply-To: <301066@nixpkgs.nixlore.dev>
References: <301066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301066#issuecomment-2033344796
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea why this rebuilds the darwin stdenv but not linux. I'm excited to learn more!

the modification to  `pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix` most likely.
