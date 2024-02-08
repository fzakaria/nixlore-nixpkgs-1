From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `image.repart` is not reproducible
Date: Thu, 08 Feb 2024 07:42:03 +0000
Message-ID: <286969.c1933516116@nixpkgs.nixlore.dev>
In-Reply-To: <286969@nixpkgs.nixlore.dev>
References: <286969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286969#issuecomment-1933516116
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I run `nix-build --check` on a derivation that produces an image with your patch, It's still not reproducible. It'd be worthwhile to investigate this further but I don't currently have the time to do it.

Hmm. Could you send me a reproducer for this? For my specific image (which I unfortunately cannot share here yet), the patch enabled reproducibility across my testing machines. I'd be happy to investigate further on this.

> @msanft I changed the title to reflect the general issue and not only (a possibly partial) solution.

I'm not sure about this. IMO, the environment not reaching `systemd-repart` is definitely an issue and should be fixed. There may be other issues making it's output irreproducible, but these then could be tracked in other GH issues IMO. I don't have a strong opinion about this though, just wanted to clarify why I picked this title in the first place.
