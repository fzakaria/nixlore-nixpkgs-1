From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.eslint: fix alias
Date: Wed, 04 Sep 2024 22:44:00 +0000
Message-ID: <339641.r2281534632@nixpkgs.nixlore.dev>
In-Reply-To: <339641@nixpkgs.nixlore.dev>
References: <339641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339641#pullrequestreview-2281534632
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for handling this! :tada:

As an aside, I find it concerning that CI doesn't pick up on the `Alias <pkg-name> is still in node-packages.nix` error _before_ the change is merged... Packages being moved to the top-level seem to trip up on this fairly regularly. :cry:

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
