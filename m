From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editline: enable sigstop
Date: Mon, 27 May 2024 08:31:09 +0000
Message-ID: <314657.c2132947954@nixpkgs.nixlore.dev>
In-Reply-To: <314657@nixpkgs.nixlore.dev>
References: <314657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314657#issuecomment-2132947954
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested jush without this change and it looks like it just segfaults, when I ctrl-z. With the feature enabled it behaves like nix first and than segfaults.
Considering that simple features like this won't work, I am inclined to drop jush from nixpkgs again as it also has not received many commits
