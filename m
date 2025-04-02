From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Wed, 02 Apr 2025 07:27:24 +0000
Message-ID: <394620.r2734907781@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#pullrequestreview-2734907781
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* Change looks good 
* Indeed builds reproducibly for me now

Might be worth PRing your patch upstream - while indeed there don't seem to have been recent changes upstream, this might make the change easier to find for other distro packagers that would like to build reproducibly.

Reviewed-by: raboof <raboof@users.noreply.github.com>
