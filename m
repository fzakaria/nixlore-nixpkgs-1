From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.10.1 -> 8.11.0
Date: Wed, 06 Nov 2024 11:55:27 +0000
Message-ID: <353968.c2459553733@nixpkgs.nixlore.dev>
In-Reply-To: <353968@nixpkgs.nixlore.dev>
References: <353968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353968#issuecomment-2459553733
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build most tests so far.

`pycurl` fails because of a Python segfault during one of its tests. I can reproduce this on `HEAD^` of this branch.
