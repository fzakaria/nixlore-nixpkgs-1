From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix missing dependencies in __sandboxProfile and __impureHostDeps
Date: Tue, 27 Feb 2024 00:16:22 +0000
Message-ID: <291456.r1902227055@nixpkgs.nixlore.dev>
In-Reply-To: <291456@nixpkgs.nixlore.dev>
References: <291456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291456#pullrequestreview-1902227055
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built `glib` (as a random heavily-depended-on package), `musescore`, `qtpass`, `qtkeychain`, and all their dependencies on `x86_64-linux` with this change.

Thanks for reducing one super irritating edge in Nixpkgs!

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
