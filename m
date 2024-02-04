From: "Ligthiago" <Ligthiago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdl: init at 0.15.1
Date: Sun, 04 Feb 2024 00:57:05 +0000
Message-ID: <286179.c1925506308@nixpkgs.nixlore.dev>
In-Reply-To: <286179@nixpkgs.nixlore.dev>
References: <286179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286179#issuecomment-1925506308
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, don't know why checks not successful. Review seems ok:

Result of `nixpkgs-review pr 286179` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tdl

Binary also works fine:
```
/home/user/.cache/nixpkgs-review/pr-286179/results/tdl/bin/tdl version
Version: 0.15.1
```
