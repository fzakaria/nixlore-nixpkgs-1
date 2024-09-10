From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: refactor structuredAttrs support
Date: Tue, 10 Sep 2024 16:38:09 +0000
Message-ID: <340858.c2341449189@nixpkgs.nixlore.dev>
In-Reply-To: <340858@nixpkgs.nixlore.dev>
References: <340858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340858#issuecomment-2341449189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've noticed a lot of PRs targeting staging recently dealing with various aspects of support for `__structuredAttrs` -- is there a tracking issue for better support I can use to look at recent changes? For example, I'm not familiar with the function being used in this PR, `concatTo`.

There is no tracking issue, the discussion around this all happened in https://github.com/NixOS/nixpkgs/pull/318614.
