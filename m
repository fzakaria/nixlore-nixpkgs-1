From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: fix assertion text & show def files
Date: Fri, 20 Sep 2024 09:25:02 +0000
Message-ID: <343212.c2363272233@nixpkgs.nixlore.dev>
In-Reply-To: <343212@nixpkgs.nixlore.dev>
References: <343212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343212#issuecomment-2363272233
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks alright. I think the mistake was made because `opt.foo` renders as an option path, but `toPretty` doesn't do that; not that it matters much.

Could you add a regression test to `nixos/modules/misc/nixpkgs/test.nix`?
