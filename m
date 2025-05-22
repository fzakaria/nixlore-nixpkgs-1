From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Thu, 22 May 2025 17:06:55 +0000
Message-ID: <409677.c2901975851@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-2901975851
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think the issue could be that you use the unstable channel here and below: https://github.com/vkravets/nix-darwin-dot/blob/e16d2ecf2c0f663f79bc48096f4c66ce2556ca97/flake.nix#L6
