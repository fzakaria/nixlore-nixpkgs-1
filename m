From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia: drop
Date: Sun, 03 Dec 2023 22:30:23 +0000
Message-ID: <270254.c1837620540@nixpkgs.nixlore.dev>
In-Reply-To: <270254@nixpkgs.nixlore.dev>
References: <270254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270254#issuecomment-1837620540
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of #270155 which triggered this discussion of removal, it's also that upstream doesn't provide a working reproducible setup to build Python wheels - requiring nixpkgs to carry some large-ish patches that regularly break and require upkeep.
