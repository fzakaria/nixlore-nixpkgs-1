From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sat, 04 May 2024 17:53:43 +0000
Message-ID: <306216.r2039522439@nixpkgs.nixlore.dev>
In-Reply-To: <306216@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#pullrequestreview-2039522439
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking good, i would however actually make use of the upstream dbus service file and use substituteInPlace to fix the paths on it.

Also remember to squash your commits eventually, you want two commits:
1) `maintainers: add Tommimon` where you *only* add the entry in the maintainers file
2) `mcontrolcenter: init at 0.4.1` where all the rest is squashed into it
The maintainer addition should come first in the history.
