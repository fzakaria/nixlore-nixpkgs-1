From: "Falcon23K" <Falcon23K@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Tue, 15 Sep 2026 19:26:23 +0000
Message-ID: <332658.c5686832682@nixpkgs.nixlore.dev>
In-Reply-To: <332658@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#issuecomment-5686832682
X-GitHub-Login: Falcon23K
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get the source build to work, but I failed. For a source build there needs to be upstream changes to the package-lock.json because of many resolved URLs not being present. Even after fixing this localy I had other problems. Now i can build it, but the program doesn't start properly and I cant figure out why. To say it simply it is not a simple  nodejs build.

I am willing to create a new PR with the newest version as an appImage build. If this is sufficient.

I really want the package in the repo, if someone else can figure out how to build it from source it would be fine by me.
