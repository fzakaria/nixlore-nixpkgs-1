From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bore-cli: 0.5.0 -> 0.5.1
Date: Tue, 11 Jun 2024 14:22:40 +0000
Message-ID: <318945.c2160898149@nixpkgs.nixlore.dev>
In-Reply-To: <318945@nixpkgs.nixlore.dev>
References: <318945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318945#issuecomment-2160898149
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, should be mergable.

Tested with ` nix run "github:r-ryantm/nixpkgs/auto-update/bore-cli"#bore-cli -- local 8000 --to bore.pub` on both m1 darwin and x86_64-linux. Both build and seem to run correctly.
