From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Sat, 09 Dec 2023 21:11:37 +0000
Message-ID: <273146.c1848684500@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848684500
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub already publishes your username anywhere you commit with your email address, and the GitHub ID is publicly available based on the username. So is this really private information? Not being able to look up a maintainer's GitHub username does make pinging them cumbersome:

1. Look through the nixpkgs log for their email address.
2. Go to `https://github.com/NixOS/nixpkgs/commit/COMMIT_ID`.
3. Copy the username listed as the author.

I'd suggest a different approach: If you want to be listed as a maintainer, you must consent to us listing the one thing that is critical for follow-ups: you GitHub username.
