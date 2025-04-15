From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sooperlooper: unbreak, moderinize
Date: Tue, 15 Apr 2025 15:09:52 +0000
Message-ID: <398722.c2805990567@nixpkgs.nixlore.dev>
In-Reply-To: <398722@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722#issuecomment-2805990567
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but out of curiosity why do you use finalAttrs instead of rec?

It makes overriding the version also effect the tag. It is also makes it more readable because only finalAttrs is added to the scope instead of the entire attrset contents. 

> It seems less robust to me.

Not sure what that is supposed to mean...
