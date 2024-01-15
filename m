From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd-ui: run nixosTests.lxd.ui by default
Date: Mon, 15 Jan 2024 13:42:20 +0000
Message-ID: <281091.r1821712175@nixpkgs.nixlore.dev>
In-Reply-To: <281091@nixpkgs.nixlore.dev>
References: <281091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281091#pullrequestreview-1821712175
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add `nixosTests` to the argument attrset at the top.

```
error: undefined variable 'nixosTests'
```
