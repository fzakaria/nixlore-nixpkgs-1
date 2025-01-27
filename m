From: "Erothas" <Erothas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Mon, 27 Jan 2025 01:55:58 +0000
Message-ID: <372422.c2614716932@nixpkgs.nixlore.dev>
In-Reply-To: <372422@nixpkgs.nixlore.dev>
References: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422#issuecomment-2614716932
X-GitHub-Login: Erothas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Erothas](https://github.com/Erothas) symlink `~/.local/share/lutris/runtime/umu/umu-run` to the umu-run binary that you installed from nixpkgs and it will work

Have you tested this yourself? Because it does not seem like it has done anything for me. Unless I am missing something really simple and obvious here. 

`ln -s /run/current-system/sw/bin/umu-run ~/.local/share/lutris/runtime/umu/umu-run` this is what I did. Simple enough.
