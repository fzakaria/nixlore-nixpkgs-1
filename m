From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: q2pro: fails to create SDL window
Date: Wed, 21 May 2025 19:32:03 +0000
Message-ID: <407056.c2899027404@nixpkgs.nixlore.dev>
In-Reply-To: <407056@nixpkgs.nixlore.dev>
References: <407056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407056#issuecomment-2899027404
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried reverting https://github.com/NixOS/nixpkgs/commit/4727c8692f2abed91768dce93cc7d54e8c7c03c2 from `staging-next` and that seems to allow `q2pro` and `bzflag` to launch successfully again. CC: @emilazy
