From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Another call for Darwin maintainers
Date: Wed, 26 Mar 2025 10:30:51 +0000
Message-ID: <323144.c2753934100@nixpkgs.nixlore.dev>
In-Reply-To: <323144@nixpkgs.nixlore.dev>
References: <323144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323144#issuecomment-2753934100
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I want to help fixing failing darwin packages whenever they come up with the `darwin-maintainers` ping.

A considerable portion of my (very few) contributions are about un-breaking darwin packages:
- https://github.com/NixOS/nixpkgs/pull/389261
- https://github.com/NixOS/nixpkgs/pull/385701
- https://github.com/NixOS/nixpkgs/pull/375602
- https://github.com/NixOS/nixpkgs/pull/215775
- https://github.com/NixOS/nixpkgs/pull/191785

I daily drive a MacBook Air M2 and can test for both `aarch64-darwin` and `x86_64-darwin` specific PRs. I also use a config with `sandbox = true` and `auto-allocate-uids = true`, so sometimes I run into obscure issues, but I think it is a good thing because I can submit a fix before they reach others.

Thank you for your consideration. :D
