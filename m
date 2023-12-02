From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.elaborate: fix passing `rust` (more)
Date: Sat, 02 Dec 2023 16:44:57 +0000
Message-ID: <271707.c1837199525@nixpkgs.nixlore.dev>
In-Reply-To: <271707@nixpkgs.nixlore.dev>
References: <271707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271707#issuecomment-1837199525
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should check out of tree Rust builders to see what they do regarding that.
> 
> Regarding what exactly?

Regarding whether they pass `rust.config` or `rustc.config` if they setup cross compilation.
