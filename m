From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: make eval for non-native platforms less incorrect
Date: Wed, 12 Feb 2025 21:54:29 +0000
Message-ID: <378922.c2654926420@nixpkgs.nixlore.dev>
In-Reply-To: <378922@nixpkgs.nixlore.dev>
References: <378922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378922#issuecomment-2654926420
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to internal implementation details, the conditionals in those top-level attributes like `chromedriver`, `electron` and `jdk` are evaluated based on the value from `builtins.currentSystem` and not the system passed to `import <nixpkgs> { }`.

Could you point me to where that happens? I can't find it.
