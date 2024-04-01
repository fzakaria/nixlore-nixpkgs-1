From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.6.4 -> 0.8.0
Date: Mon, 01 Apr 2024 09:13:52 +0000
Message-ID: <298589.c2029456502@nixpkgs.nixlore.dev>
In-Reply-To: <298589@nixpkgs.nixlore.dev>
References: <298589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298589#issuecomment-2029456502
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada This does not build for me or [for Hydra](https://hydra.nixos.org/eval/1805313?filter=quickwit&compare=1805302&full=#tabs-errors):

```
error: A hash was specified for chitchat-0.8.0, but there is no corresponding git dependency.
```
