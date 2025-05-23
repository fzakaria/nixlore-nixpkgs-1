From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] hyprlandPlugins.hy3: 0.48.0 -> 0.49.0
Date: Fri, 23 May 2025 09:46:54 +0000
Message-ID: <409793.c2903888278@nixpkgs.nixlore.dev>
In-Reply-To: <409793@nixpkgs.nixlore.dev>
References: <409793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409793#issuecomment-2903888278
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution and welcome to Nixpkgs!

> This is my first contribution, so let me know if I'm missing something

PR title and PR body is fine, but please cherry-pick the commit properly. (https://github.com/NixOS/nixpkgs/commit/41b894265a0bdf746a8d41f7382a07ea5a8cf02e)

```
# first remove this commit
git reset HEAD~1 --hard
# then cherry pick the actual commit
git cherry-pick -x 41b894265a0bdf746a8d41f7382a07ea5a8cf02e
```

It is recommended to not change/reword the cherry picked commit and leave it as it is. You can however, resolve any conflicts if occurred during the process.
