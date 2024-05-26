From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nats-py: set darwinAllowLocalNetworking
Date: Sun, 26 May 2024 21:09:15 +0000
Message-ID: <313659.c2132396612@nixpkgs.nixlore.dev>
In-Reply-To: <313659@nixpkgs.nixlore.dev>
References: <313659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313659#issuecomment-2132396612
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm, it seems to work on the darwin community builder.

The community builder's `nix.conf` specifies `sandbox = relaxed`, but drvs in nixpkgs should build with `sandbox = true`
