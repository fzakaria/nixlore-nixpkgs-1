From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Mon, 09 Dec 2024 14:28:28 +0000
Message-ID: <355484.c2528114457@nixpkgs.nixlore.dev>
In-Reply-To: <355484@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#issuecomment-2528114457
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notice @mateusauler.

I've simplified the patch to removing only the update calls, not the functions themselves (less potential breakages in the future) and updated the package to `0.2.4`.
