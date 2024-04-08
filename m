From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support using system fonts in Steam interface
Date: Mon, 08 Apr 2024 15:51:46 +0000
Message-ID: <302591.c2043108751@nixpkgs.nixlore.dev>
In-Reply-To: <302591@nixpkgs.nixlore.dev>
References: <302591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302591#issuecomment-2043108751
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In comparison, noto and source han have 62 and 111 MB respectively.
I guess this is because they are packaged as TTC files, which will include a lot of variants.
I already use Source Han Sans on my system, but for other users that may be a lot to ask in terms of closure size increase...

Does wenquanyi lack any code points that I didn't notice?
If so, maybe we can explore some way to create a "minimal" version of one of those packages.
