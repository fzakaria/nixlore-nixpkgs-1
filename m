From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] logseq 0.9.20 -> 0.10.6
Date: Wed, 07 Feb 2024 14:41:28 +0000
Message-ID: <285583.c1932191574@nixpkgs.nixlore.dev>
In-Reply-To: <285583@nixpkgs.nixlore.dev>
References: <285583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285583#issuecomment-1932191574
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noted some graphics accelleration error messages in the logs when starting logseq-0.10.6, but the application itself works fine.

`[12641:0207/153638.540702:ERROR:shared_context_state.cc(99)] Skia shader compilation error`

Unfortunately that seems to be a common Electron thing (especially with bundles), see #270699. An `rm ~/.config/Logseq/GPUCache -rf` resolves this.
