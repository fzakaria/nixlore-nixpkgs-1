From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bug fix in signal desktop update script
Date: Tue, 12 Dec 2023 16:39:43 +0000
Message-ID: <273721.r1777980848@nixpkgs.nixlore.dev>
In-Reply-To: <273721@nixpkgs.nixlore.dev>
References: <273721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273721#pullrequestreview-1777980848
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change the commit message to something like:

```
signal-desktop: fix jq not present in nix-shell
fix `nix-update` command arguments
```
