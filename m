From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] nextcloud, nextcloud-notify_push: set platforms to linux
Date: Tue, 30 Jan 2024 22:31:00 +0000
Message-ID: <284207.c1918014497@nixpkgs.nixlore.dev>
In-Reply-To: <284207@nixpkgs.nixlore.dev>
References: <284207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284207#issuecomment-1918014497
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, thanks!

My intention with cherry-picking the maintainers commit is to avoid future merge conflicts when backporting via labels (maintainers of notify_push changed). Would you prefer something else?

EDIT: added link to failed backport by label
https://github.com/NixOS/nixpkgs/pull/283970#issuecomment-1913097945
