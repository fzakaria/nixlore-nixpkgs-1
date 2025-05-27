From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 27 May 2025 16:42:08 +0000
Message-ID: <392804.c2913259864@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2913259864
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion!

I thought @s0me1newithhand7s was busy so I went ahead and addressed some of the review comments.

I will stop now. @s0me1newithhand7s you can start from the point I pushed, to avoid extra work.

```
git reset HEAD~1 --hard
git pull --rebase
git fetch upstream
git rebase upstream/master
```

1. removes your local changes
2. pulls the changes from your branch on GitHub (the ones I just pushed)
3. fetch upstream branches
4. rebase your branch on upstream master
