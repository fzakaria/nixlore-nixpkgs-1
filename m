From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Tue, 11 Nov 2025 07:15:02 +0000
Message-ID: <372422.c3515298481@nixpkgs.nixlore.dev>
In-Reply-To: <372422@nixpkgs.nixlore.dev>
References: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422#issuecomment-3515298481
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just happened to stumble upon a [post in the Lutris forum](https://forums.lutris.net/t/lutris-cant-use-proton-anymore/21606/19), which also dealt with the problem of UMU not working.

It's possible that this is also a problem with execution rights from older Lutris versions, which could be solved by setting the correct permissions on `~/.local/share/lutris/runtime/umu/umu_run.py` or by deleting the Lutris configuration and initializing them with a newer version. So maybe also check the rights after creating some symlinks without recreating the folder first.
