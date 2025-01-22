From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motif: fix and enable strictDeps, fix cross build
Date: Wed, 22 Jan 2025 11:30:14 +0000
Message-ID: <375381.c2606993441@nixpkgs.nixlore.dev>
In-Reply-To: <375381@nixpkgs.nixlore.dev>
References: <375381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375381#issuecomment-2606993441
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would make sense to swap the order of the commits, so we're not setting the motif value incorrectly and then immediately setting it in the following commit.
