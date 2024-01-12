From: "leroycep" <leroycep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glauth: init at 2.3.0
Date: Fri, 12 Jan 2024 23:17:15 +0000
Message-ID: <265471.c1890132793@nixpkgs.nixlore.dev>
In-Reply-To: <265471@nixpkgs.nixlore.dev>
References: <265471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265471#issuecomment-1890132793
X-GitHub-Login: leroycep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I probably won't take over it. Mostly I just wanted to document what I'd done somewhere publicly.

Also, I've switched to lldap. I liked the idea of putting service accounts in a configuration file and user accounts in a sqlite database, but glauth doesn't support that ATM.
