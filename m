From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat/upgrade winbox to ver 4.0beta
Date: Sat, 07 Sep 2024 20:14:23 +0000
Message-ID: <340352.c2336428554@nixpkgs.nixlore.dev>
In-Reply-To: <340352@nixpkgs.nixlore.dev>
References: <340352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340352#issuecomment-2336428554
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My 'pkgs/tools/admin/winbox/default.nix' should be well-formated, I run `nix-shell -p nixfmt --command 'nixfmt pkgs/tools/admin/winbox/default.nix'` but nothing changed. Could you help me to address this issue?

`nix-shell -p nixfmt-rfc-style` or don't pass -p when run in the root of your nixpkgs git directory.
