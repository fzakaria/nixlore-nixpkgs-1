From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g4music: 3.7.2 -> 3.8 and rename package to gapless
Date: Fri, 26 Jul 2024 02:25:24 +0000
Message-ID: <330019.r2200794462@nixpkgs.nixlore.dev>
In-Reply-To: <330019@nixpkgs.nixlore.dev>
References: <330019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330019#pullrequestreview-2200794462
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash your commits into:

```
g4music: rename to gapless and move to pkgs/by-name
gapless: 3.7.2 -> 3.8
```

And the first commit should also include adding alias.
