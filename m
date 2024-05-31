From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mastodon: 4.2.8 -> 4.2.9
Date: Fri, 31 May 2024 09:47:34 +0000
Message-ID: <315952.c2141635191@nixpkgs.nixlore.dev>
In-Reply-To: <315952@nixpkgs.nixlore.dev>
References: <315952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315952#issuecomment-2141635191
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Damn, I'm sorry. We could revert the change and add release notes for 24.05? On the other hand your setup isn't explicitly supported by the module, so some breakage might be expected, even on stable. What do you think would be best way forward?

Edit: I just realised we actually test for externally run nginx. I'll revert then, I think it doesn't matter so much with 24.05 almost ready.
