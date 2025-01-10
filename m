From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.zfs.extraPools doesn't work after merge of #352391
Date: Fri, 10 Jan 2025 17:42:56 +0000
Message-ID: <364995.c2583339059@nixpkgs.nixlore.dev>
In-Reply-To: <364995@nixpkgs.nixlore.dev>
References: <364995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364995#issuecomment-2583339059
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm still observing this issue on bffc22eb12172e6db3c5dde9e3e5628f8e3e7912

where the pools declared in `boot.zfs.extraPool` are not imported (I've only listed zfs pool in that settings, no pool is listed in `fileSystem.*`)
