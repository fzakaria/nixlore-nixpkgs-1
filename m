From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Mon, 02 Jun 2025 16:45:49 +0000
Message-ID: <384838.c2931553129@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#issuecomment-2931553129
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, this is the test case that timed out for me on Linux, and so I added to the skip list. But it has never hanged for me on macOS. And I'm also building with `sandbox = relaxed`.
