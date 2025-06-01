From: "ccritter" <ccritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nice-dcv-client fails
Date: Sun, 01 Jun 2025 03:18:09 +0000
Message-ID: <361129.c2926368020@nixpkgs.nixlore.dev>
In-Reply-To: <361129@nixpkgs.nixlore.dev>
References: <361129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361129#issuecomment-2926368020
X-GitHub-Login: ccritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, give the above PR #412817 a look -- I've gotten it mostly working for me at the latest version, but if you can let me know if you have any issues that'd be super valuable. 

As for your notes @bsima, I hit all those same issues along the way and unfortunately only found this thread toward the end of my journey _after_ smacking headfirst into all those roadblocks. That particular issue was fixed by ensuring the `gdk-pixbuf-query-loaders` script runs.
