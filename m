From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Thu, 09 May 2024 14:06:54 +0000
Message-ID: <309937.c2102732585@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2102732585
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit hard for me to tell exactly, but it seems that `HEAD@{742}` is the one. After resetting to it, take a look at your `git log` and squash any extra commits into your initial commit. Then "softly reset" the commit, then commit the maintainer file, and then your package, after that ***make sure to force push your changes***.
