From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cook-cli: init module
Date: Thu, 17 Apr 2025 10:48:54 +0000
Message-ID: <399226.c2812486371@nixpkgs.nixlore.dev>
In-Reply-To: <399226@nixpkgs.nixlore.dev>
References: <399226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399226#issuecomment-2812486371
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

> Let me know if you are aware of a better way of testing nixos modules, like there is `nixpkgs-review` for testing packages.

Not that I’m aware of. I just added the module from my local nixpkgs on my imports = [];, so
it isn’t great either.
