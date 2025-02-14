From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 08:08:15 +0000
Message-ID: <381975.c2658543773@nixpkgs.nixlore.dev>
In-Reply-To: <381975@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#issuecomment-2658543773
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think a cherry-picked commit from another PR should be merged as a part of this.

I disagree. It's a minor dependency for that PR, this one, and also a third one.

Including minor dependencies in a larger PR is fine IMO.

> We should try to get that one merged first, and keep this as a draft until then.

#365111 has been inactive for a few weeks and still needs some cleanup work before being merged. It also has merge conflicts.

#356882 is another PR that packages `pyzstd` as a transitive dependency, but that is even more stale and also has merge conflicts.
