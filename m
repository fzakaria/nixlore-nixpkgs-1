From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Wed, 01 May 2024 20:14:02 +0000
Message-ID: <306077.c2089063219@nixpkgs.nixlore.dev>
In-Reply-To: <306077@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#issuecomment-2089063219
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've gone through and tried to upgrade as many packages as possible, most failed, which is not a problem, but one blocks this PR; zls, the zig language server.

Upstream updated it 5 days ago to be compatible with zig 0.12, and a PR for updating it exists already: #308248

That has to be merged before this PR, otherwise something like `nix shell nixpkgs#{zig,zls}` would install incompatible versions of zig and its language server, which I deem unacceptable.
