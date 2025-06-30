From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aider-chat: 0.84.0 -> 0.85.0, update homepage
Date: Mon, 30 Jun 2025 21:40:06 +0000
Message-ID: <421269.c3020886564@nixpkgs.nixlore.dev>
In-Reply-To: <421269@nixpkgs.nixlore.dev>
References: <421269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421269#issuecomment-3020886564
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im thinking just an mkif with a check on the various conditionals to define the update script. This should do the trick, we can always figure out a better way later.
