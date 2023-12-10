From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `obs-studio`
Date: Sun, 10 Dec 2023 00:01:36 +0000
Message-ID: <273205.c1848786394@nixpkgs.nixlore.dev>
In-Reply-To: <273205@nixpkgs.nixlore.dev>
References: <273205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273205#issuecomment-1848786394
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple things:

1. 23.05 will be EOL soon, just a heads up
1. Using the rev `0561103cedb1` as specified in your "host os" line of the `nix-info` output, it pulls from the cache. I can only assume you're using a different rev or some override/overlay. Even rebuilding from that rev in my case produces no errors. Can you provide a config to reproduce?
