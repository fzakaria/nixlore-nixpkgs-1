From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv Rust fixes
Date: Sun, 19 Nov 2023 10:08:37 +0000
Message-ID: <268168.c1817808438@nixpkgs.nixlore.dev>
In-Reply-To: <268168@nixpkgs.nixlore.dev>
References: <268168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268168#issuecomment-1817808438
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ericson2314 can I get your ack for dropping the assertion that at most one of "rust" and "rustc" is given? Caused eval to fail; reason now explained in the first commit message.

Also had to make it possible to pass in `rustcTargetSpec` for similar reasons, also now explained in commit message.
