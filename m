From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Fri, 14 Mar 2025 21:17:23 +0000
Message-ID: <388332.c2725794425@nixpkgs.nixlore.dev>
In-Reply-To: <388332@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#issuecomment-2725794425
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @illdefined, got all the tests working now!
> 
> Added what you mentioned with adding GOPATH to PATH as well as including some test files that the unit tests expect.

Some people might prefer including the test data through a `let` binding, but I personally prefer to keep them as attributes, which makes them overrideable.
