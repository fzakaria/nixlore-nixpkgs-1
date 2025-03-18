From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-24.11] ceph: 19.2.0 -> 19.2.1
Date: Tue, 18 Mar 2025 18:13:55 +0000
Message-ID: <388087.c2734297414@nixpkgs.nixlore.dev>
In-Reply-To: <388087@nixpkgs.nixlore.dev>
References: <388087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388087#issuecomment-2734297414
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase to make sure the checks are still fine and all that.…
Since I pulled a lot of stuff over from *master* one could review just the diff to that:

```bash
git fetch origin master pull/388087/head
git diff origin/master origin/pull/388087/head -- pkgs/tools/filesystems/ceph/
```

It's pretty much everything except for c314e80587f9617258be0225497473fbdcc34ae4 (as per last commit message), plus it's been running on my machine for a while.

@nh2: whenever you have some time to spare, I'd appreciate the review ^^
