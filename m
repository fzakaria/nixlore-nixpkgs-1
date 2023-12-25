From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: configurable package and extraPackages
Date: Mon, 25 Dec 2023 21:49:04 +0000
Message-ID: <276525.c1869127559@nixpkgs.nixlore.dev>
In-Reply-To: <276525@nixpkgs.nixlore.dev>
References: <276525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276525#issuecomment-1869127559
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you try without the semicolon? That's the only difference I see between the example and the config I use.
> 
> Indeed, that did the trick! We should probably update the example.

Done.

Oops.  I think this bug snuck in because the configuration was originally in nix, but then we moved it to a `.env` file and I just copy-pasted the nix code.
