From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elixir-ls: fix elixir stdlib code detection, elixir: fix deterministic builds and 1.17 max OTP
Date: Tue, 15 Jul 2025 21:00:54 +0000
Message-ID: <423588.c3075643951@nixpkgs.nixlore.dev>
In-Reply-To: <423588@nixpkgs.nixlore.dev>
References: <423588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423588#issuecomment-3075643951
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, tracked down the failures to a [regression in shebang patching](https://github.com/NixOS/nixpkgs/pull/414448). The fix for this is in [staging already](https://github.com/NixOS/nixpkgs/pull/423137), so many erlang/elixir packages are broken until that gets to master.
