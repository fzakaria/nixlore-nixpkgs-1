From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: touying
Date: Thu, 30 Jan 2025 22:09:49 +0000
Message-ID: <375811.c2625702163@nixpkgs.nixlore.dev>
In-Reply-To: <375811@nixpkgs.nixlore.dev>
References: <375811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375811#issuecomment-2625702163
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a working Nix package for touying:
https://github.com/sid115/touying

I successfully compiled a test file to HTML, but since I'm not familiar with this package, I cannot verify its behavior with more complex use cases.

Before I proceed to open a PR, I’d like to highlight two points:

1. **Dependency Issue**: The `argparse` dependency is not yet available in Nixpkgs. My understanding is that this would require two separate PRs: one to add `argparse` to Nixpkgs and another for `touying`, which depends on it. Could someone confirm if this approach is correct?
2. **Maintenance Concerns**: I do not use this software regularly, so I feel I might not be the best person to maintain it.
