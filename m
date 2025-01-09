From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: Fix update script
Date: Thu, 09 Jan 2025 19:07:09 +0000
Message-ID: <370732.c2581057490@nixpkgs.nixlore.dev>
In-Reply-To: <370732@nixpkgs.nixlore.dev>
References: <370732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370732#issuecomment-2581057490
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW based on this [discussion upstream](https://chromium-review.googlesource.com/c/crosvm/crosvm/+/5921156/comment/825edb20_a7b024db) it probably makes sense to just switch to unstableGitUpdater for sommelier along with crosvm.
