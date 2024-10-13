From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 19:29:38 +0000
Message-ID: <348184.c2409096609@nixpkgs.nixlore.dev>
In-Reply-To: <348184@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#issuecomment-2409096609
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should help you:

```
git remote add upstream git@github.com:NixOS/nixpkgs
git fetch
git checkout master
git rebase upstream/master
git push origin master --force
```

Pro tip: create a custom branch next time you submit a PR against a Github project.
