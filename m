From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Sun, 10 Dec 2023 12:46:09 +0000
Message-ID: <273146.c1848955509@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848955509
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zeuner I opened #273332 to revert both GitHub account additions (I don't think we need to include anything extra like you did in this PR though). While we can't squash the history, a revert is better than nothing. Fully agreed that the original PR shouldn't have been merged without your consent. I'll merge the linked PR in a bit.

I actually was also unsure about the comment. However, how would you intend to avoid future similar actions? It seems that people with commit rights gladly do detective work to figure out personal data and publish it, thinking that not giving consent was "just an overlook" (https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1848583981).

Maybe a better solution would be a defined magic value for the data fields which is documented as "no consent given". This way, not giving consent would be explicit and (in contrast to the comment solution) also machine readable. From a GDPR perspective, this might be mandated anyways.
