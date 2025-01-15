From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Wed, 15 Jan 2025 15:20:39 +0000
Message-ID: <373493.c2593171014@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2593171014
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@konradmalik Sorry, my mistake. I misinterpreted the docs while minimizing the example from one of my scripts. The --bootloader flag seems to need an efi-variable-store here (that can be removed, after you are done. I updated the example above.

I also asked in the "nix on macos" matrix channels about tricks for me to reproduce this locally or otherwise debug this. EDIT: and did receive one: By turning the sandbox off, i can reproduce this locally 🎉 

This means for now, you might be able to build successfully, with tests enabled if you enable the nix sandbox for that build
