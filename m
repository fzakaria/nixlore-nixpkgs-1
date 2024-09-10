From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] waycheck: 1.2.1 -> 1.3.1 and some additional TLC
Date: Tue, 10 Sep 2024 13:45:15 +0000
Message-ID: <340881.c2340851245@nixpkgs.nixlore.dev>
In-Reply-To: <340881@nixpkgs.nixlore.dev>
References: <340881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340881#issuecomment-2340851245
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I was always under the assumption that you need an update script for it to work properly. On the other hand, without an update script, a human can't manually run `nix-shell maintainers/scripts/update.nix --argstr package <attr>`
