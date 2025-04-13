From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Sun, 13 Apr 2025 16:02:51 +0000
Message-ID: <395063.c2800010066@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2800010066
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The first (unreasonable) approach is to branch out from staging and group all the libsoup related updates on a branch
> 
> This sounds nicest to me? It lets things be reviewed separately and avoids the need to merge loads of PRs all at the same time.

Sure, i'd agree - but i am not sure who would be able to make that happen. I am happy to contribute towards the goal of dropping `libsoup_2_4` and from chatting with @nyabinary on matrix they are likely on board too. But i do not have the power to make branches, i am not even a committer.
