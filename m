From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/soteria: does not work as polkit auth agent
Date: Mon, 03 Feb 2025 17:11:43 +0000
Message-ID: <379104.c2631592131@nixpkgs.nixlore.dev>
In-Reply-To: <379104@nixpkgs.nixlore.dev>
References: <379104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379104#issuecomment-2631592131
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream had an issue with retagging a release (looking at you vaskel), and I partially forgot about updating the package since. Could you see if the bug can be reproduced if building the latest commit directly using the flake?

Edit: the hash is indeed outdated, you are not running the latest commit (which should have a fix for the regression.) I'm sending a PR shortly.
