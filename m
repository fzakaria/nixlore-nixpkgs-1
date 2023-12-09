From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Sat, 09 Dec 2023 21:46:01 +0000
Message-ID: <273146.c1848720207@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848720207
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this becomes policy, it should be possible to submit new packages without a maintainer entry.

Isn't that already possible? Plenty of packages don't have a maintainer. It's just more at risk of being removed or falling into breakage *eventually* unless *someone* takes care of it. There is of course no problem maintaining it without being the official maintainer.

In general, there's no need to assume bad faith, as I gather from your comments so far. Thinking that the GitHub username and ID fields were mandatory is a reasonable mistake to make, not an attempt at doxing.
