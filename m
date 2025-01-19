From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 19 Jan 2025 11:16:43 +0000
Message-ID: <368739.c2600815026@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2600815026
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess for future non-space-related questions it is better to start a new issue relevant to it or in some cases a Discourse thread and mention me there.

`btrfs filesystem df` is more useful for space use than `df`, and 2GiB free is compatible with BtrFS running out of space… I am afraid that grow-balance-shrink for such cases might be the most efficient approach if you want to run BtrFS close to capacity.
