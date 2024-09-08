From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langgraph-{sdk,checkpoint,checkpoint-postgres,checkpoint-sqlite} Sept. 6 2024 update
Date: Sun, 08 Sep 2024 19:33:02 +0000
Message-ID: <340224.c2336798907@nixpkgs.nixlore.dev>
In-Reply-To: <340224@nixpkgs.nixlore.dev>
References: <340224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340224#issuecomment-2336798907
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec Would you like to run the following command to trigger again the Eval?

```
git checkout master
git pull
git checkout checkpoint-postgres-darwin
git rebase master
git push -f
```
