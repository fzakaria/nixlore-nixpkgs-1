From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gcalcli:_Runtime_error_=E2=80=9CNo_module_named_'google.api?= =?utf-8?q?=5Fcore'=E2=80=9D?=
Date: Fri, 23 Aug 2024 23:12:40 +0000
Message-ID: <326353.c2307913215@nixpkgs.nixlore.dev>
In-Reply-To: <326353@nixpkgs.nixlore.dev>
References: <326353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326353#issuecomment-2307913215
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is simply a problem with how `nix-shell` works. Its supposed use is for a development environment. Use `nix run` instead.
See e.g. https://github.com/NixOS/nixpkgs/issues/16591.
