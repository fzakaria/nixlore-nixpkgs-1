From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Sun, 21 Jan 2024 04:34:30 +0000
Message-ID: <282470.r1834906562@nixpkgs.nixlore.dev>
In-Reply-To: <282470@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#pullrequestreview-1834906562
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll need to add your new package to `pkgs/top-level/all-packages.nix` (you can grep for other packages living in the `applications/networking/p2p/` subdirectory to see how they are included).

I'm pretty sure you'll also need to make sure each commit of yours is formatted correctly; your first commit was, but the second one that fixes formatting was not. In this case, I think I'd suggest rebasing and squashing your second commit into the first one anyway.
