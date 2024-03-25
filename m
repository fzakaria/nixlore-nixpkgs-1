From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parrot: 1.6.0-unstable-2024-02-28 -> 1.6.0
Date: Mon, 25 Mar 2024 15:15:05 +0000
Message-ID: <298846.c2018244945@nixpkgs.nixlore.dev>
In-Reply-To: <298846@nixpkgs.nixlore.dev>
References: <298846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298846#issuecomment-2018244945
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we remove the update script, I'm pretty sure the bot will try to update it anyway...

Is there some test we can come up with that fails on 1.6.0 and passes on the unstable version? That should prevent the bot from updating it.
