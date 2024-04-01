From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix `repl` with a relative flake path
Date: Mon, 01 Apr 2024 18:52:50 +0000
Message-ID: <300335.c2030354283@nixpkgs.nixlore.dev>
In-Reply-To: <300335@nixpkgs.nixlore.dev>
References: <300335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300335#issuecomment-2030354283
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer an extra test case, so that we don't lose coverage for absolute paths.
It can be quite a bit shorter. It'd be ok to check that the config is loaded (e.g. the hostname), and then assume that the rest follows the already tested code path.
