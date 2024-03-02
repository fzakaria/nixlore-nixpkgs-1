From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update-lingering` activation script is broken
Date: Sat, 02 Mar 2024 17:49:20 +0000
Message-ID: <283769.c1974863357@nixpkgs.nixlore.dev>
In-Reply-To: <283769@nixpkgs.nixlore.dev>
References: <283769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283769#issuecomment-1974863357
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I can fix this if I understand it correctly, which is that it is failing to disable linger for a user that no longer exists on the system.
