From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: 1.2.1 -> 1.3.0
Date: Sat, 24 Aug 2024 01:28:35 +0000
Message-ID: <335272.r2258281827@nixpkgs.nixlore.dev>
In-Reply-To: <335272@nixpkgs.nixlore.dev>
References: <335272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335272#pullrequestreview-2258281827
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ofborg is just failing to build the NixOS VM test on Darwin. Maybe it could be conditionalized or something but that’s not something this PR introduces.

Result of `nixpkgs-review pr 335272` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- stargazer

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
