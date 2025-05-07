From: "sachk" <sachk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.185.15
Date: Wed, 07 May 2025 15:01:27 +0000
Message-ID: <404938.c2858943652@nixpkgs.nixlore.dev>
In-Reply-To: <404938@nixpkgs.nixlore.dev>
References: <404938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404938#issuecomment-2858943652
X-GitHub-Login: sachk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, but you have introduced a merge commit instead of rebasing. Can you properly rebase and then force-push so as to have a single commit on your branch?.

Yeah, sorry I assumed github wouldn't do that with the UI and then it took me a moment to fetch nixpkgs master to fix it. I'm not sure it'll fix the issue given I was only about 20 commits behind though.

I assume it's the issue fixed by #387337 given this seems to be the issue in the logs.

```
       > FileExistsError: [Errno 17] File exists: '/nix/store/a7b10d819rsr329czk7473600gw9j835-zed-editor-0.185.10-vendor/reqwest-0.12.15'
```
