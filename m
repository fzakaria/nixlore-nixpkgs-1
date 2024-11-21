From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: avoid potential script injection attack
Date: Thu, 21 Nov 2024 09:45:17 +0000
Message-ID: <357753.c2490594499@nixpkgs.nixlore.dev>
In-Reply-To: <357753@nixpkgs.nixlore.dev>
References: <357753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357753#issuecomment-2490594499
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, any idea why backport PRs are not automatically evaluated? #357821

Github Actions limitation.

Some documentations and workarounds https://github.com/peter-evans/create-pull-request/blob/main/docs/concepts-guidelines.md#triggering-further-workflow-runs
