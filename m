From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Wed, 12 Mar 2025 17:53:17 +0000
Message-ID: <389092.c2718672527@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#issuecomment-2718672527
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just confirmed that the tzlocal its on the exegol repo in dependencies and its only for arch like darwin and that what exactly happens since my arch is linux it works fine and on darwin the tzlocal is missing

FYI, this is why it helps to mark the platform(s) you've built on when creating the PR. That checklist at the top helps reviewers know what still needs to be tested.
