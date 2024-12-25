From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Wed, 25 Dec 2024 21:12:58 +0000
Message-ID: <365428.c2562000977@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2562000977
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, you split the package to make the update script work. It didn't work.

No. Another contributor asked to split the package and separate the library for an update script. I approved that PR. However, that attempt failed.


> Now you merge the package again - to make update script work. But we can't confirm.

No. This update script will probably not work -- it has never worked before. However, in the current state, the update script will never work. 

> This seems pointless. We should make sure that the update script works after merging the packages - before merging the PR.

It hasn't worked. Perhaps a new update script will work, but I don't know. I haven't created any update scripts yet.

> In any case, the commits should be split into merge and update - independently of whether we can confirm the update script working this way or not. Different kind of changes shouldn't be in the same commit.

OK. I removed the update part and only included the merging of the library into the package -- e.g. the original state.
