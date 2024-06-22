From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: 1.8.9-2-20230920 -> 1.8.9-3-20240619
Date: Sat, 22 Jun 2024 21:40:18 +0000
Message-ID: <262323.c2184198854@nixpkgs.nixlore.dev>
In-Reply-To: <262323@nixpkgs.nixlore.dev>
References: <262323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262323#issuecomment-2184198854
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, could you update to the [latest version](https://pixinsight.com/forum/index.php?threads/pixinsight-1-8-9-3-released.23507/)?

Hey :) That is unfortunately not that easy. The last two versions started checking if they are installed to `/opt` and allow for no other option anymore. I've tried to create a bubblewrap around the installer to make it think it is installing to `/opt` instead of `$out` but wasn't successful so far. Possibly it needs to be ported to an FHS env. I will try again, though.
