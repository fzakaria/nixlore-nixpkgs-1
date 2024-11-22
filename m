From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Fri, 22 Nov 2024 17:43:10 +0000
Message-ID: <357162.c2494405843@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2494405843
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have modified this PR to search in `$1/share/ant/lib` instead of `$1/lib/ant/lib`, as the former is a better location. https://github.com/NixOS/nixpkgs/pull/358204 changes the location in the Ant package itself; it would be ideal to merge that first, but it shouldn't break anything if this is merged first.
