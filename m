From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: fix darwin build
Date: Mon, 09 Dec 2024 04:32:21 +0000
Message-ID: <348092.c2526868149@nixpkgs.nixlore.dev>
In-Reply-To: <348092@nixpkgs.nixlore.dev>
References: <348092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348092#issuecomment-2526868149
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I don't use sandbox on darwin.

Oh, my bad: I didn't realise that `nixpkgs-review` would rebase the PR on top of `master`, and I can reproduce the failure if I rebase it on top of a commit from the date you ran `nixpkgs-review`.

I think this was breaking due to #349555, which I've now pushed a fix for; do you want to try it again?
