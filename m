From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Sun, 10 Nov 2024 09:11:12 +0000
Message-ID: <350645.c2466651366@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#issuecomment-2466651366
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> r-ryantm definitely can't update this without an update script. however, the linked upstream pr in one of my comments should help resolve the issue of needing to switch from pnpm(though that still needs to be fully tested once upstream releases a new version of the pds)

Yep. The next bump will need to be manually and tested if new `pnpm` hook will work this time, if yes we can drop the lock file
