From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libtorrent-rasterbar-aarch64-unknown-linux-gnu-2.0.11 fails with Could NOT find Python3
Date: Mon, 07 Jul 2025 17:26:13 +0000
Message-ID: <422565.c3046000765@nixpkgs.nixlore.dev>
In-Reply-To: <422565@nixpkgs.nixlore.dev>
References: <422565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422565#issuecomment-3046000765
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thank you so much @SuperSandro2000 !

First of all, thank you for your quick reply and finding a fix. Great to see what `nativeBuildInputs = [ cmake python3 ];` can do! I'll close this issue once I've tested it with your PR.

And thank you as well for this feedback on how to make the bug report more efficient. My next report will be more concise and include all of the logs 👍
