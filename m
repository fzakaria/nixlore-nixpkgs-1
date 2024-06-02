From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sun, 02 Jun 2024 06:04:30 +0000
Message-ID: <302759.c2143712979@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2143712979
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try `import { test } from "playwright/test";` instead?

Thanks! I think that did something, however, I see that official examples still use `@playwright/test`, so I think it would be good if that continued working.

However, now I get `Error: test file "test1.test.ts" should not import test file "test2.test.ts"` and I don't know why, they definitely do not import each other, and this did not happen before.

> but i'm not sure how useful is it in the nix context:

What do you mean?
