From: "qwertychouskie" <qwertychouskie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on AMD GPU
Date: Tue, 08 Jul 2025 05:20:59 +0000
Message-ID: <294143.c3047395952@nixpkgs.nixlore.dev>
In-Reply-To: <294143@nixpkgs.nixlore.dev>
References: <294143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-3047395952
X-GitHub-Login: qwertychouskie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought flatpak was supposed to isolate the dependencies from the host system.

Normally yes, but Mission Center has to run some of the gatherer stuff outside the sandbox for it to work properly.  I think I was told at some point that NixOS same something like `steam-run` that simulates a normal directory structure?  It may work if you use that, worth a shot anyways.
