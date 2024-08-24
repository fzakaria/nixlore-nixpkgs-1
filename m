From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gcalcli:_Runtime_error_=E2=80=9CNo_module_named_'google.api?= =?utf-8?q?=5Fcore'=E2=80=9D?=
Date: Sat, 24 Aug 2024 00:25:04 +0000
Message-ID: <326353.c2307952834@nixpkgs.nixlore.dev>
In-Reply-To: <326353@nixpkgs.nixlore.dev>
References: <326353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326353#issuecomment-2307952834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To confirm, this is the correct behavior as well?

Yes. The point is that `nix-shell` recreates the environment that the package is built in, which sets `$PYTHONPATH`.

If there is a way to fix this without unsetting `$PYTHONPATH` then I'm happy to accept it but I don't see one right now.
