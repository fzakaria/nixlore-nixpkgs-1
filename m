From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Sun, 13 Jul 2025 15:55:34 +0000
Message-ID: <387986.c3067126723@nixpkgs.nixlore.dev>
In-Reply-To: <387986@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#issuecomment-3067126723
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could propably also reactivate the tests that need git-annex

Yes, you can add them. Judging by the description, some of them may require an internet connection. They should be left disabled.

> Or was there a reason to exclude git-annex from the dependencies?

~~No. I don't remember why, but I don't think there was any particular reason for it.~~

Perhaps I understand why it wasn't added to the dependencies :) It's probably better to add a dependency for testing, but the package can work without it and may not need to be linked.
