From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 15 Jan 2025 15:11:43 +0000
Message-ID: <368739.c2593129619@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2593129619
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests in question are full VM tests to check that an LVM2 change doesn't have any weird effects it definitely should not be able to have. Just updating the system doesn't need them, sure.

I think review requests to non-members do not actually work, so all package maintainers are automatically invited to the organisation. You might be able to use the mergebot even without being organisation member (just due to being the package maintainer), not sure, but some things on GitHub break without org membership.

Merge access (committer status) is given by a decision of a special small team, usually based on a contributor's track record of contributions and reviews, it is OK to self-nominate after tens of commits and tens of reviews, sometimes active contributors nominate others.
