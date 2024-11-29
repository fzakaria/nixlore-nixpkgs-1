From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Fri, 29 Nov 2024 18:16:38 +0000
Message-ID: <359152.c2508244469@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#issuecomment-2508244469
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the technical functionality of hooks, @jopejoe1, but I note that they're _really_ hard to discover, and their impact is pretty inscrutable, whereas the impact of `fetchdeb` is really easy to read and understand what it does (fetch a `.deb` file!).

I'm with @Pandapip1 that having `fetchdeb` and `fetchrpm` be top-level fetchers seems like a good idea... and I'm with you that the functionality of unpacking them should remain in the hooks, rather than be embedded in the fetcher.

Do we all agree on that as a way forward?
