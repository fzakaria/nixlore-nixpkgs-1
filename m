From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_14
Date: Wed, 15 Jan 2025 04:23:49 +0000
Message-ID: <373400.c2591620328@nixpkgs.nixlore.dev>
In-Reply-To: <373400@nixpkgs.nixlore.dev>
References: <373400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373400#issuecomment-2591620328
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. well the only lldb that builds are lldb_18 and lldb_19. looks like to patch will need:

https://github.com/llvm/llvm-project/commit/68744ffbdd7daac41da274eef9ac0d191e11c16d at least. also `vscode-extensions.vadimcn.vscode-lldb` seems to have a new release.

[edit] https://github.com/llvm/llvm-project/commit/73e15b5edb4fa4a77e68c299a6e3b21e610d351f is also required for lldb_16 and under
