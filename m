From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal: nixos-stable branch
Date: Wed, 08 Nov 2023 02:49:43 +0000
Message-ID: <266149.c1800925756@nixpkgs.nixlore.dev>
In-Reply-To: <266149@nixpkgs.nixlore.dev>
References: <266149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266149#issuecomment-1800925756
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a user chooses a stable release, they expect stability. Our `nixos-2x.xx` branches are a promise to maintain that stability (outside of things like security fixes of course). Automatically upgrading the branch breaks that promise. In fact there are many users still using 22.11 intentionally, because for various reasons they need to upgrade on their own schedule.

Therefore I am **strongly against** this proposal.

If you really want the latest, use `nixos-unstable`, that is what it is there for.
