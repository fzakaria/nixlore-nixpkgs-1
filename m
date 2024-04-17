From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Wed, 17 Apr 2024 08:00:38 +0000
Message-ID: <298680.c2060645285@nixpkgs.nixlore.dev>
In-Reply-To: <298680@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#issuecomment-2060645285
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM except for the 'apply lints' commit that doesn't seem very related

It is not related indeed, but I had to make changes on that file and noticed a lot of things that can be removed. I don't think anybody would care to submit a PR to remove unused bindings to be honest, but happy to adjust the commit message if there are better suggestions.
