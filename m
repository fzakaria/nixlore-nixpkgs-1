From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer: Reword comments in the generated configuration.nix and hardware-configuration.nix files
Date: Sun, 22 Sep 2024 14:55:08 +0000
Message-ID: <343732.c2366825708@nixpkgs.nixlore.dev>
In-Reply-To: <343732@nixpkgs.nixlore.dev>
References: <343732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343732#issuecomment-2366825708
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'll be more confusing when `sudo nixos-generate-configuration` eventually overrides user's `hardware-configuration.nix`, which *may* have changes unless the user is clearly pointed at the correct file.

Not to discourage this PR, but I think the current wording clearly communicates the possibility of this issue, and explains what to do instead (configuration.nix is not overriden, hardware-configuration.nix *is*)
