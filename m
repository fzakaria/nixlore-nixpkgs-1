From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfsTools: 4.6.1 -> 4.7.2
Date: Mon, 30 Jun 2025 00:25:47 +0000
Message-ID: <415303.r2969610757@nixpkgs.nixlore.dev>
In-Reply-To: <415303@nixpkgs.nixlore.dev>
References: <415303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415303#pullrequestreview-2969610757
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Need to investigate why some dependent packages fail with nixpkgs-review

```
3 packages failed to build:
cider-2 exodus flexoptix-app
```

The mirrors were down when I ran nixpkgs-review (twice), so these packages couldn't build
