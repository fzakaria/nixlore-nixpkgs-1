From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Improve debuggabilitiy
Date: Wed, 18 Dec 2024 02:36:58 +0000
Message-ID: <364308.c2550179941@nixpkgs.nixlore.dev>
In-Reply-To: <364308@nixpkgs.nixlore.dev>
References: <364308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364308#issuecomment-2550179941
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just caught this: https://github.com/Infinisil-s-Test-Organization/nixpkgs/actions/runs/12385167025/job/34571123648?pr=37

> Workflow was not successful (conclusion: ), cannot make comparison

So we just need to also check that it's not `""` in addition to not being `null`
