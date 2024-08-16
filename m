From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] node-gyp: init at 10.2.0
Date: Fri, 16 Aug 2024 08:25:12 +0000
Message-ID: <334377.c2293064990@nixpkgs.nixlore.dev>
In-Reply-To: <334377@nixpkgs.nixlore.dev>
References: <334377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334377#issuecomment-2293064990
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish this didn't require adding 5,000 lines of `package-lock.json` though.

I too feel the same. I was wondering, do we have a clue why upstream won't track such a file in their repository? That's the best I found:

[nodejs/node-gyp@`020e2bd` (#1573)](https://github.com/nodejs/node-gyp/pull/1573/commits/020e2bdb6836b57462cccac6083a67f074019658)
