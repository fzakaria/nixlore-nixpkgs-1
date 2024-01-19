From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: fix build
Date: Fri, 19 Jan 2024 19:06:59 +0000
Message-ID: <282063.c1900960296@nixpkgs.nixlore.dev>
In-Reply-To: <282063@nixpkgs.nixlore.dev>
References: <282063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282063#issuecomment-1900960296
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru thank you for coming by !
nice find regarding gcc.
I feel though that if this is only a matter of not considering warnings as errors, then it's a better deal since we already have the gcc bump.
I'm sure nsjail will use latest gcc on their next update.
They also have some protobuf issues they have to solve.

Let me know if you disagree, but personally I would just go for this PR.
