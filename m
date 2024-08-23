From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Fri, 23 Aug 2024 18:19:46 +0000
Message-ID: <335666.c2307588263@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2307588263
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't contribute much to the discussion above but I read through the diffs ✅ 

> `flagsArray` ... visible in `postX`-hooks

I have some concerns over what the `flagsArray` pattern means for https://github.com/NixOS/nixpkgs/issues/296544 (example: use part of the cmake build phase and part of the pypa-build phase in the same derivation)
