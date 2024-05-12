From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: unstable-2023-10-06 -> unstable-2024-05-12
Date: Sun, 12 May 2024 16:42:11 +0000
Message-ID: <311087.c2106310589@nixpkgs.nixlore.dev>
In-Reply-To: <311087@nixpkgs.nixlore.dev>
References: <311087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311087#issuecomment-2106310589
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. As the last step, the last two of your commits can be squashed into your first commit (as they are not significant).
Use `git rebase --interactive HEAD~3`, change the last two commits from `pick` to `squash`. Save changes. 
Then force push.
