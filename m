From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitwatch: fix module accounting
Date: Tue, 03 Dec 2024 07:43:07 +0000
Message-ID: <361346.c2513771728@nixpkgs.nixlore.dev>
In-Reply-To: <361346@nixpkgs.nixlore.dev>
References: <361346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361346#issuecomment-2513771728
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am fine with this change, but it's not really a "fix" right ? More a cosmetic change ?

No, it is fix. Without line in `module-list.nix`, the gitwatch module is missing.
