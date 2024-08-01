From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Thu, 01 Aug 2024 09:41:06 +0000
Message-ID: <331384.c2262606236@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2262606236
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres to be honest, I didn't know how averse we - the nix community - were towards changing such a base function. It's my first time touching that part of the code. Essentially, I feared that this would introduce breaking changes because the function will return something else.

I agree though that having only one function is better for plenty of reasons and I'm happy you're pushing towards to that! So I'll update the PR.
