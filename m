From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Thu, 06 Jun 2024 21:24:38 +0000
Message-ID: <309937.r2103242628@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#pullrequestreview-2103242628
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

In the future, when you have merge conflict on a PR, you can checkout `master` then pull with a rebase (make sure to update your fork master first) and then do a `git rebase` on your local branch.

```console
git checkout master
# you can add `origin master` to be very explicit
git pull --rebase
git checkout add-bricktore-package
git rebase master
```

Then resolve any conflict

Reviewed-by: 4evy <4evy@users.noreply.github.com>
