From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 01:16:20 +0000
Message-ID: <293838.c2035908900@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035908900
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's hard to test

it's really not, it's basically just nesting two for-each loops.

in my experience it isn't difficult to make src eval either.

> hard to guarantee going forward.

1. nixpkgs doesn't guarantee stability outside of stable releases
2. i've only ever seen one pattern that breaks this expectation: indexing src based on the value of the current system
