From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 08 Jan 2025 12:26:12 +0000
Message-ID: <368739.c2577550511@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2577550511
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, so your system profile is not too large… do you have a large user profile? Or is the large thing on `/` actually something else? (Is it a PostgreSQL database by any chance? Because there you also have migrations needing extra space…)

Re: PRs — one is a large rebuild around Python (Python packages tend to be updated in large batches, people who are not normally maintaining this set of things are reluctant to make a decision about making an exception); another is where you have recently asked for an opinion of a specific committer. Being an addition of not-too-well-known unfree package doesn't help either (in the sense of how many people care about this kind of things)
