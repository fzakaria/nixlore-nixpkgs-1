From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: disable output buffering
Date: Fri, 05 Jan 2024 16:58:58 +0000
Message-ID: <278223.c1878983166@nixpkgs.nixlore.dev>
In-Reply-To: <278223@nixpkgs.nixlore.dev>
References: <278223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278223#issuecomment-1878983166
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Jan 03, 2024 at 12:36:23PM -0800, Sandro wrote:
> Someone has an idea why this only popped up now? The php.ini file
> didn't change for a long time and the nextcloud check was only
> refactored in 28 and the condition very similar to 27.

It's been the default in PHP since forever and I can't see any relevant
changes in nixpkgs either. My best bet is the [refactoring of the setup
checks API](https://github.com/nextcloud/server/pull/32550)
inadvertently fixed something, but I cannot say for sure.
