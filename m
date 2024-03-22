From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/avahi handle bogus services gracefully
Date: Fri, 22 Mar 2024 14:52:32 +0000
Message-ID: <298069.c2015273548@nixpkgs.nixlore.dev>
In-Reply-To: <298069@nixpkgs.nixlore.dev>
References: <298069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298069#issuecomment-2015273548
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: This, together with #269599, should be backported to 23.11.

And #269599 should possibly be merged to 23.05 too (given that `oldestSupportedRelease` was `2305` at the time that PR was merged).
