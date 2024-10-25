From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Revert #16903 zfs: Force sync on shutdown
Date: Fri, 25 Oct 2024 18:20:58 +0000
Message-ID: <343014.c2438540306@nixpkgs.nixlore.dev>
In-Reply-To: <343014@nixpkgs.nixlore.dev>
References: <343014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343014#issuecomment-2438540306
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matdibu They don’t. Most distributions have data loss on shutdown in this configuration, but it’s less noticeable, since they reuse the same filename for system updates instead of getting a new hash. NixOS instead fails to boot.

haha, that's crazy

thank you for your fix, and apologies for misunderstanding things in the first place
