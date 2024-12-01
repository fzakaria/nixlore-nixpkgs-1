From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halloy: 2024.12 -> 2024.14
Date: Sun, 01 Dec 2024 13:07:23 +0000
Message-ID: <359000.r2471420112@nixpkgs.nixlore.dev>
In-Reply-To: <359000@nixpkgs.nixlore.dev>
References: <359000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359000#pullrequestreview-2471420112
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would suggest to split this up into two commits. One `halloy: fix use upstream Cargo.lock` where you put the changes to the Cargo.lock file and a second `halloy: 2024.12 -> 2024.14` where you update the package.
