From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace gitUpdater with nix-update-script (part 1)
Date: Wed, 26 Feb 2025 16:21:04 +0000
Message-ID: <383218.c2685554826@nixpkgs.nixlore.dev>
In-Reply-To: <383218@nixpkgs.nixlore.dev>
References: <383218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383218#issuecomment-2685554826
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To really make a significant improvement regarding update scripts, I suggest coming up with some interface that would tie source specifications together with how to update them, which would allow avoiding a lot of manual work to specify these
