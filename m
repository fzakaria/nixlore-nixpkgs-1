From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: mark darwin platforms as badPlatforms
Date: Sat, 29 Mar 2025 15:44:57 +0000
Message-ID: <392215.c2763554516@nixpkgs.nixlore.dev>
In-Reply-To: <392215@nixpkgs.nixlore.dev>
References: <392215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392215#issuecomment-2763554516
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @usertam I'll add a short description to this PR referencing the lib(std)c++ differences, so that it's ready for merging?

Yes, you can do that. I do think it is ready for merging already since the upstream issue link is in the commit.

Only that it might be more appropriate to add patches from upstream, instead of marking it broken ONLY IF the upstream is responsive and pushes a fix to master. That might be what committers are waiting for (or they are just busy).
