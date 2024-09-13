From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Fri, 13 Sep 2024 14:40:57 +0000
Message-ID: <341596.r2303312913@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#pullrequestreview-2303312913
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I’ve been wanting to do this. It makes sense. The caveat here is that we currently use it for our own tests, so we need to do something there. I have some wip stuff to make the tests test more Kernel versions, and also a separate wip to test our Kernel compat spec against the `META` in the ZFS source. Might be a bit on those, though.

Ofc, none of that blocks this, as it’s just a warning for now, and I agree we should at least mark our intent to remove it.

Not sure if this also warrants an entry in the release notes.
