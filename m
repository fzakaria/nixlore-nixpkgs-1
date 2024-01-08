From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `backblaze-b2`'s executable to `b2`
Date: Mon, 08 Jan 2024 09:57:54 +0000
Message-ID: <278098.c1880686904@nixpkgs.nixlore.dev>
In-Reply-To: <278098@nixpkgs.nixlore.dev>
References: <278098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278098#issuecomment-1880686904
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I still think making the less ambiguous name the default is the best choice. However it would be nice to make it as easy as possible to install with the b2 name for those who prefer/depend on it. For example maybe we could add support for backblaze-b2.override { name = "b2"; }. The default value could remain backblaze-b2.

I would be fine with that. 

> (Or even better, is there a common alias helper in nixpkgs? It may be nice to have something like lib.aliasExecutable "${pkgs.backblaze-b2}/bin/backblaze-b2" "b2" that can be used for any executable)

while I like the idea, I think this would be tricky to get right with autocompletions and all.
