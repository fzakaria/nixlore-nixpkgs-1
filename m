From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fairseq: fix build
Date: Sun, 25 Feb 2024 12:05:20 +0000
Message-ID: <291227.c1962913351@nixpkgs.nixlore.dev>
In-Reply-To: <291227@nixpkgs.nixlore.dev>
References: <291227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291227#issuecomment-1962913351
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it exhausts the time limit on hydra, all the while consuming one of its costly build slots.
