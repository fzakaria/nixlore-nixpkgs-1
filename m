From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] readest: 0.9.51 -> 0.9.55
Date: Wed, 04 Jun 2025 07:21:23 +0000
Message-ID: <413638.c2938905017@nixpkgs.nixlore.dev>
In-Reply-To: <413638@nixpkgs.nixlore.dev>
References: <413638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413638#issuecomment-2938905017
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work and won't cause mass-pings:

```
$ git fetch upstream
$ git rebase upstream/master
$ git push -f
```
