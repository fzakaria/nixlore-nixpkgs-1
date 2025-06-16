From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 13:10:42 +0000
Message-ID: <416808.c2976599154@nixpkgs.nixlore.dev>
In-Reply-To: <416808@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#issuecomment-2976599154
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ``SyntaxError: Unexpected non-whitespace character after JSON at position 424``

Can we debug by adding some `try catch`s that print more info about what failed (but still then throw another exception)?

I only see two calls to `JSON.parse` in the workflow, assuming this isn't coming from the JS API bindings.
