From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 22 Aug 2024 19:12:16 +0000
Message-ID: <327902.c2305456034@nixpkgs.nixlore.dev>
In-Reply-To: <327902@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#issuecomment-2305456034
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it doesn't eval, that's certainly one reason.
You'll have to add yourself as a maintainer, separately, in the first commit (`maintainers: add lutzberger`), to the full maintainers list.

Also, the contents of the commits don't really match the messages, anything touching the mingtest package should be in the mingtest init commit.

If you need a reference, you can look at other merged, init PRs from first-time contributors: https://github.com/NixOS/nixpkgs/issues?q=label%3A%2212.+first-time+contribution%22+is%3Amerged+in%3Atitle+init
