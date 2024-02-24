From: "plustik" <plustik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Etebase-server fails with PydanticUserError
Date: Sat, 24 Feb 2024 23:25:15 +0000
Message-ID: <291257.c1962756045@nixpkgs.nixlore.dev>
In-Reply-To: <291257@nixpkgs.nixlore.dev>
References: <291257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291257#issuecomment-1962756045
X-GitHub-Login: plustik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix the problem in this branch: https://github.com/plustik/nixpkgs/tree/fix/EtebaseServerWrongFastapi, but the tests of fastapi keep failing, probably because other python-modules, that fastapi depends on, were updated since fastapi v0.103.1 was in nixpkgs and are now also incompatible with fastapi v0.103.1.
