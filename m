From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 14:32:53 +0000
Message-ID: <402086.c2844957623@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2844957623
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way this can all be worked around when built as a native executable. That way it's also faster. The drv I made for that is [here](https://github.com/dtomvan/nixpkgs/blob/01ee4e4d3af4906336fb63a91593525d53ffe58e/pkgs/by-name/pk/pkl/package.nix) if you are interested in copying some parts of that.
