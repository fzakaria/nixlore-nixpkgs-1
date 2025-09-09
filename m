From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 09 Sep 2025 11:24:56 +0000
Message-ID: <395160.c3270249491@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3270249491
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should change that, because this is how all the other xxxCond functions behave as well, right? This condition is just to decide whether to recurse into an attrset or not, by definition.

Yes, that's why I'm wondering about renaming. I was under the impression that this PR would superseed #342330, but I'm not able to achieve what I'm trying to do with this implementation. Considering that making the change would still let you be able to achieve the normal map cond, I was hoping we could change it. Alternatively, implement `mapAttrsToListRecursiveCond` in terms of `collect'`.
