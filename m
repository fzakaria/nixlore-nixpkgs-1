From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Wed, 19 Feb 2025 14:38:34 +0000
Message-ID: <383162.c2668846626@nixpkgs.nixlore.dev>
In-Reply-To: <383162@nixpkgs.nixlore.dev>
References: <383162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162#issuecomment-2668846626
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X]  Move `lightning-app` from `passthru.lightning-app` to its own `app` output. Meaning it's always built when building `lightning-terminal` from source, but not downloaded from a cache unless explicitly asked using `lightning-terminal.app`
Note: `out` has to be the first element of `outputs` for `mainProgram` to work.
