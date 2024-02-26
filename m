From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update-lingering` activation script is broken
Date: Mon, 26 Feb 2024 20:36:06 +0000
Message-ID: <283769.c1965222039@nixpkgs.nixlore.dev>
In-Reply-To: <283769@nixpkgs.nixlore.dev>
References: <283769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283769#issuecomment-1965222039
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't a quick and acceptable fix be to not fail when disabling lingering fails because the user doesn't exist, and still clean up the dangling linger file? It does seem like a preferable fix to wholesale reverting this, and one that should hopefully be relatively minor.
