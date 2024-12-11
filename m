From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-signing-helper: init at 1.3.0, 1.3.0 -> 1.4.0
Date: Wed, 11 Dec 2024 12:32:41 +0000
Message-ID: <361907.c2535867803@nixpkgs.nixlore.dev>
In-Reply-To: <361907@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907#issuecomment-2535867803
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do I need to do to get this over the line?

Once the various checks on the PR are showing green (either because you disable them internally, or fix them), you will need someone with the commit bit to merge it. There are not so many such people and they are inundated with requests

My suggestion would be to check the recent commit history of `nixpkgs` and find someone who has merged a broadly similar PR recently (e.g. golang based), and request a review from them via GitHub
