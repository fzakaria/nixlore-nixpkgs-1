From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Sun, 04 Feb 2024 09:16:51 +0000
Message-ID: <279426.c1925651826@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1925651826
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

for the benefit of everyone to know, this PR is currently stalled. Since the proper fix involves fixing the bubblewrap, and the previous attempt [has been abandoned](https://github.com/NixOS/nixpkgs/pull/267504).

I would like to know how should everyone here want me to proceed this one:

Please use emoji to vote:

1. :rocket: : create a new PR fixing bubblewrap properly, which means a further delay with no predictable end date.
2. :+1: proceed with the current workaround, and explain better why it works, which means an ETA of 1 week.
3. :frowning_face:   declare insync package be booted from nixpkgs, and move on with as a flake for people still want to use it (including me).

I will source opinion here then decide. And if there is not enough feedback in one week or so, I will make one decision and ask some cooperation to get the required things done.
