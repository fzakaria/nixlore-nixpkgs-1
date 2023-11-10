From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifgen: init at 1.2.0
Date: Fri, 10 Nov 2023 09:44:23 +0000
Message-ID: <266595.r1724403080@nixpkgs.nixlore.dev>
In-Reply-To: <266595@nixpkgs.nixlore.dev>
References: <266595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266595#pullrequestreview-1724403080
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 266595` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gifgen

I've downloaded a random video from https://techhub.social/@yurnidiot@mstdn.social/111383172115294335 as mp4, executed
```
gifgen -w 250 test.mp4
```
Result:

![test](https://github.com/NixOS/nixpkgs/assets/49727155/dcb435f2-0fe2-44e3-be8b-0948064b0112)

LGTM :)

Reviewed-by: katexochen <katexochen@users.noreply.github.com>
