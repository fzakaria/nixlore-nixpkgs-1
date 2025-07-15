From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gqrx
Date: Tue, 15 Jul 2025 16:37:12 +0000
Message-ID: <425469.c3074364642@nixpkgs.nixlore.dev>
In-Reply-To: <425469@nixpkgs.nixlore.dev>
References: <425469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425469#issuecomment-3074364642
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has been fixed somewhere between the current nixpkgs-unstable and master branches, specifically 52d200b8c0eaa53cff81a16b3fee0e4301dcdd7a.

Build succeeds in current master branch:

```
$ git rev-parse HEAD
dab3a6e781554f965bde3def0aa2fda4eb8f1708
$ nix-build -A gqrx
/nix/store/2hgcin43v8nrsj83kdrkfb6wwg8qv7an-gqrx-2.17.7
```

So the next channel update should fix it.
