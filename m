From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] node-gyp: init at 10.2.0
Date: Fri, 16 Aug 2024 08:56:23 +0000
Message-ID: <334377.c2293114445@nixpkgs.nixlore.dev>
In-Reply-To: <334377@nixpkgs.nixlore.dev>
References: <334377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334377#issuecomment-2293114445
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we have a clue why upstream won't track such a file in their repository?

Technically projects that use node-gyp should include it in their `devDependencies`, so you shouldn't need to install it globally. I think such kinds of libraries are not recommended to ship a lock file.
