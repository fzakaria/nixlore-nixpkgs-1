From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add a gdb wrapper capable of lazy loading pwndbg's gdbinit.py
Date: Mon, 29 Apr 2024 06:47:02 +0000
Message-ID: <307609.c2081994757@nixpkgs.nixlore.dev>
In-Reply-To: <307609@nixpkgs.nixlore.dev>
References: <307609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307609#issuecomment-2081994757
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about this solution? https://github.com/NixOS/nixpkgs/pull/307655
It should still allow you to load `~/.nix-profile/share/pwndbg/gdbinit.py` but now you can just use the normal gdb executable.
