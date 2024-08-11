From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: add patch to fix hydra failure
Date: Sun, 11 Aug 2024 13:37:27 +0000
Message-ID: <333764.c2282764171@nixpkgs.nixlore.dev>
In-Reply-To: <333764@nixpkgs.nixlore.dev>
References: <333764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333764#issuecomment-2282764171
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the error different? Seems like the same `SIGPIPE`: `make[2]: *** [Makefile:11: network-bridge.png] Broken pipe`.
