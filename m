From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Sat, 23 Mar 2024 01:20:25 +0000
Message-ID: <280501.c2016263602@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-2016263602
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps if you factored the changes to `unstableGitUpdater` out into a seperate PR (without the changes to version numbers) this would be easier to merge?  that should also bring the number of rebuilds down from thousands to zero.
