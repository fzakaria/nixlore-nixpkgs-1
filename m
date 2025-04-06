From: "mou" <mou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.plugins.addPlugins
Date: Sun, 06 Apr 2025 17:20:37 +0000
Message-ID: <394070.c2781520181@nixpkgs.nixlore.dev>
In-Reply-To: <394070@nixpkgs.nixlore.dev>
References: <394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394070#issuecomment-2781520181
X-GitHub-Login: mou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand how difficult it is to maintain such a diverse set of packages with different compatibility issues. But maybe it is worth reverting the breaking changes until the issue is resolved? Nixpkgs stable, besides JetBrains IDEs, contains a lot of updates. Since there are still no fixes in unstable, the affected users are required to remove broken packages from the configuration or either try to figure out which revision is working and create an overlay from this revision.
