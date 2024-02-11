From: "maxteufel" <maxteufel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colord: 1.4.6 -> 1.4.7
Date: Sun, 11 Feb 2024 16:39:44 +0000
Message-ID: <283184.c1937804083@nixpkgs.nixlore.dev>
In-Reply-To: <283184@nixpkgs.nixlore.dev>
References: <283184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283184#issuecomment-1937804083
X-GitHub-Login: maxteufel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I believe this update causes the `colord.service` unit to fail on startup, when for some reason, the `/var/lib/colord` directory does not exist (such as when installing a new system, or when using an ephemeral root file system).
