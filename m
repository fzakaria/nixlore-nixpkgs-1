From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgal: 5.6.2 -> 6.0.1
Date: Sun, 16 Feb 2025 20:58:37 +0000
Message-ID: <381225.c2661615138@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225#issuecomment-2661615138
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is fine to move forward by default but create a new `cgal_5` package. OpenSCAD stable releases are kind of too-infrequent to be woth not switching the default.

If we have `cgal_5`, then pinning whatever needs the old version is easy; but if you run nixpkgs-review and pin stuff as needed, that would also be nice.

Thanks!
