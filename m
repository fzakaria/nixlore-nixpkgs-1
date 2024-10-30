From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: fix darwin builds
Date: Wed, 30 Oct 2024 18:33:36 +0000
Message-ID: <352305.c2448046001@nixpkgs.nixlore.dev>
In-Reply-To: <352305@nixpkgs.nixlore.dev>
References: <352305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352305#issuecomment-2448046001
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the pre-built packages partially depends on musl.
The options are:
1. Remove the musl version since it's not used (or skip patching it) 
2. Restore node-pty instead of using the pre-built one. This would be helpful for BSD and RISC in the future, but may require some ongoing patching.
