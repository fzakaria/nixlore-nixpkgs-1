From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/windowManager.*: remove with lib, add package option
Date: Fri, 12 Dec 2025 17:05:40 +0000
Message-ID: <406398.c3647398056@nixpkgs.nixlore.dev>
In-Reply-To: <406398@nixpkgs.nixlore.dev>
References: <406398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406398#issuecomment-3647398056
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since we are using `cfg.package`, now, maybe `lib.getExe` could be also applied everywere?

i'm currently overwhelmed after editing those + many multi-exe packages need their `mainProgram` to be defined. maybe the entire `session` values should be reworked too: from `exe & waitPID=$!` to just `exe`

let's limit this scope to `cfg.package` only
