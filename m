From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix macOS sandbox escape via builtin builders
Date: Wed, 30 Oct 2024 20:51:18 +0000
Message-ID: <352455.c2448352745@nixpkgs.nixlore.dev>
In-Reply-To: <352455@nixpkgs.nixlore.dev>
References: <352455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352455#issuecomment-2448352745
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't point fallback paths to non-existing store paths. That would break things.
