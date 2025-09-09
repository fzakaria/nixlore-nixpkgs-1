From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 09 Sep 2025 11:31:18 +0000
Message-ID: <395160.c3270268871@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3270268871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd not change anything about this function, because it aligns with other functions that work the same way. If that means it does not replace #342330, then that PR should be continued.

> Alternatively, implement `mapAttrsToListRecursiveCond` in terms of `collect'`.

This could be done later, if it turns out to be efficient enough, I'd say.
