From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.4 -> 4.20.8
Date: Wed, 04 Jun 2025 20:50:40 +0000
Message-ID: <414048.c2941419473@nixpkgs.nixlore.dev>
In-Reply-To: <414048@nixpkgs.nixlore.dev>
References: <414048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414048#issuecomment-2941419473
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to `nixpkgs-review` this change but it's giving me an odd error.
```
$ git merge --no-commit --no-ff 4e0935010eeb09be856937b4eb7b135eef3f1374
fatal: refusing to merge unrelated histories
https://github.com/NixOS/nixpkgs/pull/414048 failed to build: Failed to merge 4e0935010eeb09be856937b4eb7b135eef3f1374 into nixpkgs-review/pr-414048/nixpkgs. git merge failed with exit code 128
```

The parent commit is https://github.com/NixOS/nixpkgs/commit/c334bfd4f9bd72260b4c14369cabc8ed33ee2ba5 so I'm not sure what it's complaining about. Maybe my local checkout is too shallow.
