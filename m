From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Fri, 20 Jun 2025 14:14:23 +0000
Message-ID: <418439.c2991793709@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-2991793709
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would personally prefer fixing `lib.getExe`, since then the reasonable _"I can't think of any edge-cases right now but I trust that `lib` has got my back"_ assumption will apply.
