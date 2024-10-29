From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Tue, 29 Oct 2024 15:50:49 +0000
Message-ID: <345444.c2444678918@nixpkgs.nixlore.dev>
In-Reply-To: <345444@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#issuecomment-2444678918
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, apologies; I missed that executable. We shouldn’t install it as `agent`, that’s much too generic a name to put on the global `$PATH`. Upstream distributes the agent as a separate package, and calls the executable for the latter `beszel-agent`; we should probably match that, at least in terms of executable name and possibly in terms of a separate output or separate package altogether.
