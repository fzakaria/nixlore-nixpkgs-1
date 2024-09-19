From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Revert #16903 zfs: Force sync on shutdown
Date: Thu, 19 Sep 2024 17:16:42 +0000
Message-ID: <343014.c2361753310@nixpkgs.nixlore.dev>
In-Reply-To: <343014@nixpkgs.nixlore.dev>
References: <343014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343014#issuecomment-2361753310
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the risks, but so should anyone who goes out of their way to set `sync=disabled`, it's not a default setting and it comes with its own documented caveats.

As it stands, we override what the user set in their zfs config, just because we know better than them.

In my mind, this is in the same spirit as shipping a patch to openzfs that outright disables the feature, but still accepts the flag and doesn't notify the user of the non-upstream behaviour.
