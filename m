From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop useless pytest-runner
Date: Mon, 23 Sep 2024 11:07:41 +0000
Message-ID: <328922.c2367897287@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922#issuecomment-2367897287
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was deprecated upstream 5y ago. Consumers need to move on.

Well, that's all well and good, if we had control over how all consumers of pytest-runner declared dependencies, but we don't.

My concerns are not about what is the abstract "correct" thing that people should do.

But if we're going down that route, then do you have a suggestion about how poetry2nix should handle this very large break?
