From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 12 Jul 2024 20:11:27 +0000
Message-ID: <326633.c2226289267@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2226289267
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as it stays close to up to date with upstream, there should be few if any issues of depending on LLVM git.

Yeah, LLVM git will pretty much always be updated on Sunday around 7 - 11 PM PST. Maybe I'll revamp the update script so we can have r-ryantm automatically do it.


> Please feel free to @ me if emscripten is holding back an LLVM git update, it's likely a sign that I should just get emscripten bumped too.

Sweet, if you have the commit bit then we can always do the update in a branch in nixpkgs instead of a fork and do it all in 1 PR.
