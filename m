From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: avro
Date: Sat, 20 Jul 2024 23:26:18 +0000
Message-ID: <317763.c2241332141@nixpkgs.nixlore.dev>
In-Reply-To: <317763@nixpkgs.nixlore.dev>
References: <317763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317763#issuecomment-2241332141
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Is that something that can be patched in nixpkgs, or is a hackage revision or upstream patch a better option?

I think the preference order is release > revision > fetchpatch > fix-in-nixpkgs (in this case, `doJailbreak`)

Thanks for the upstream fix - used it in #328772
