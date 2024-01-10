From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: use system libgit2
Date: Wed, 10 Jan 2024 17:14:22 +0000
Message-ID: <280018.c1885265561@nixpkgs.nixlore.dev>
In-Reply-To: <280018@nixpkgs.nixlore.dev>
References: <280018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280018#issuecomment-1885265561
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing all my development using this VM with SSH to github using ed25519 keys (my old key was RSA), so there's more to it than just trying to use git.

What's the result of `git remote -v`?, e.g.:

```
$ git remote -v
origin	git@github.com:feenkcom/gtoolkit.git (fetch)
origin	git@github.com:feenkcom/gtoolkit.git (push)
```

which works fine for me.  

Can you confirm that you have `ssh-agent` running and loaded?  I'm running gnome and its keyring, which automatically runs `ssh-agent` and loads my keys.
