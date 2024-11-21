From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: avoid potential script injection attack
Date: Thu, 21 Nov 2024 03:58:40 +0000
Message-ID: <357753.r2450168139@nixpkgs.nixlore.dev>
In-Reply-To: <357753@nixpkgs.nixlore.dev>
References: <357753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357753#pullrequestreview-2450168139
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh yeah nice catch. This workflow doesn't (currently) deal with secrets, so nothing bad could've happened, but still

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
