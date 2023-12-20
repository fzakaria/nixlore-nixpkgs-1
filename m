From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] wamr: 1.2.3 -> 1.3.0
Date: Wed, 20 Dec 2023 22:43:48 +0000
Message-ID: <274072.c1865240433@nixpkgs.nixlore.dev>
In-Reply-To: <274072@nixpkgs.nixlore.dev>
References: <274072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274072#issuecomment-1865240433
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, adding the label backport release-23.11 to https://github.com/NixOS/nixpkgs/pull/273129 would've caused a bot to create this PR for you. This label can be added after merge

Thanks for the suggestion. Unfortunately in this case, the backport is not clean due to a missing intermediate backport. This is why this backport has two commits.
