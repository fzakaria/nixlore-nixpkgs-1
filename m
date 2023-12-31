From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codeium-vim: patch to use nix's codeium
Date: Sun, 31 Dec 2023 15:30:39 +0000
Message-ID: <277892.c1872976043@nixpkgs.nixlore.dev>
In-Reply-To: <277892@nixpkgs.nixlore.dev>
References: <277892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277892#issuecomment-1872976043
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the kind of things that break easily, could you add a test that fails without the patch ? might be tricky since codium might try to phone home. If they expose some API to check if the binary is available, you could use that.
