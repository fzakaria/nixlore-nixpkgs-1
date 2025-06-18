From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Wed, 18 Jun 2025 21:24:20 +0000
Message-ID: <417811.c2985736316@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2985736316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Back on topic... Is there an easy way to tell the tests to run sequentially? E.g. some pytest flag? This _looks_ like a concurrency issue.
> 
> It's a known issue where `nixpkgs-review` builds python 3.12 and python3.13 releases in parallel. There's no easy fix other than disabling the test.

Use `nixpkgs-review --build-args "\-j1"`.
