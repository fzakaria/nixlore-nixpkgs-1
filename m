From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Wed, 03 Apr 2024 15:55:40 +0000
Message-ID: <300055.c2034994074@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034994074
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2015 is way before the rollback target, 2020 DoS is kind of «what compression ratio is a zip bomb» flamewar.

Hm, 2022 CVE is indeed a patch we'd need to import (and as it was initially reported for zgrep I missed when searching NIST version of CVE database, which I tried doing before asking the quesion). Although it looks that the patch for it was still merged by Lasse Collin before giving any rights to the attacker group. 

So technically the last pre-Jia-Tin commit in xz does not have any undisputed CVEs (personally, I agree with the disputed status of the DoS one)?
