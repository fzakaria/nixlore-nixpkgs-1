From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: refactor k3s multi node test
Date: Wed, 13 Nov 2024 15:16:40 +0000
Message-ID: <355230.c2473914746@nixpkgs.nixlore.dev>
In-Reply-To: <355230@nixpkgs.nixlore.dev>
References: <355230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355230#issuecomment-2473914746
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce error I got when bumping K3s to `1.31.2+k3s1` when running the test in RPi4 in this PR.
Meaning:
1) problem is unrelated to `1.31.2+k3s1` bump
2) problem is unrelated to this PR (since it showed up in K3s bump PR)
3) this PR doesn't solve `etcd` error for RPi4, it's something else.

I should open an issue for it.

Ran test at `master` but etcd error didn't show up. Weird. I was not expecting that.
Now I'm confused about what is going on.
