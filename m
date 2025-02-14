From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: reorder and tidy build process
Date: Fri, 14 Feb 2025 16:59:05 +0000
Message-ID: <370888.c2659834874@nixpkgs.nixlore.dev>
In-Reply-To: <370888@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888#issuecomment-2659834874
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just watching a build now, and at least for `gitSVN` it seems some of the documentation is still being built during the build phase, which implies _something_ isn't working as expected for this fix just yet.
