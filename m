From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild policy for tiny packages is unclear
Date: Sun, 21 Jul 2024 00:24:59 +0000
Message-ID: <288515.c2241349927@nixpkgs.nixlore.dev>
In-Reply-To: <288515@nixpkgs.nixlore.dev>
References: <288515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288515#issuecomment-2241349927
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Until that is measured, we have to assume the global average rate and 6k would be way too many rebuilds for master at that rate.

According to [this][1], for cheap builds, the average speed is 1-2 builds per second.  Assuming it is 1 build per second, 6k packages need 1.6 hour.  Assuming it needs another 1.6 hour for xz compression, the total time is 3.2 hours.  Is 3.2 hours too much for master branch?  I do not know.

[1]: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1846032052
