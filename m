From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nix-format: Better `nix-shell` message
Date: Tue, 20 Aug 2024 16:25:41 +0000
Message-ID: <335829.c2299265804@nixpkgs.nixlore.dev>
In-Reply-To: <335829@nixpkgs.nixlore.dev>
References: <335829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335829#issuecomment-2299265804
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess let's not bother ofborg with an extra eval when we know it's not related to this PR (and that whatever we do in this file, it would never be checked by ofborg anyways)
