From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.20.0
Date: Wed, 02 Oct 2024 22:20:57 +0000
Message-ID: <345905.c2389788177@nixpkgs.nixlore.dev>
In-Reply-To: <345905@nixpkgs.nixlore.dev>
References: <345905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345905#issuecomment-2389788177
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how is this meant to work?

`/home/cole/code/nixcfg` is a colocated jj/git repo.

```
~/code/nixcfg @fa401c5d*
❯ gg -d .
[2024-10-02][22:18:55][gg][INFO] start worker
```

nothing else ever happens?

I'll file an issue on nixpkgs and/or gg in a bit depending on responses. Thanks for packaging and the attention here.
