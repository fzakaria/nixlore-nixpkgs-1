From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Thu, 19 Sep 2024 22:11:05 +0000
Message-ID: <324155.c2362290551@nixpkgs.nixlore.dev>
In-Reply-To: <324155@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#issuecomment-2362290551
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, this is some niche platform, which we can disable. But probably it should not look for `headers-*-arm64.txt`, because it's 32bit platform.
