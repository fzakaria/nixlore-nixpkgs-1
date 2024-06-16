From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Sun, 16 Jun 2024 16:01:17 +0000
Message-ID: <319325.c2171752918@nixpkgs.nixlore.dev>
In-Reply-To: <319325@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#issuecomment-2171752918
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BirdeeHub thanks for the feedback.

`nix-build -A lua5_1.tests luajit.tests knot-resolver` pass. I have driven this for a few days without issues. Let's unlock the power of the lua ecosystem and finally enable rocks.nvim and neorg/orgmode in nixpkgs.

I will merge and do further testing with the previouysly mentioned plugins. Having it in staging lets us some time to correct course should we find issues.
