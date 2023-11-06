From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.parity70: mark non-free
Date: Mon, 06 Nov 2023 23:01:53 +0000
Message-ID: <265873.c1796999881@nixpkgs.nixlore.dev>
In-Reply-To: <265873@nixpkgs.nixlore.dev>
References: <265873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265873#issuecomment-1796999881
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including previous discussion: https://github.com/NixOS/nixpkgs/pull/104118#issuecomment-729345547

> Gut feels: free, as in it doesn't restrict who can use it. It does require contribution back under certain circumstances such as AGPL. Worth dinging some other folks and getting their opinions as well. @ghuntley 

> Well, it's a "free for open source or personal use" license as it seems to me. If you share your work, you can do anything. If GPL is free with conditions (provide source code if you distribute or build upon), then this should probably be a free license too. @vikanezrimaya

On a more practical side of this PR, afaik the free marking was mainly introduced as a way to identified things that could be built by hydra and distributed by NixOS. AFAIK, not a lawyer, everything built by hydra would, by virtue of being part of nixpkgs repo, already satisfy the contribution requirement. Marking this as false would stop hydra from building those packages which is something I would prefer to avoid.
