From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: actually use makeQtWrapper for symlinks
Date: Wed, 19 Feb 2025 09:13:30 +0000
Message-ID: <383082.c2668003516@nixpkgs.nixlore.dev>
In-Reply-To: <383082@nixpkgs.nixlore.dev>
References: <383082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383082#issuecomment-2668003516
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to get the number of affected package INSIDE nixpkgs.

There are affected packages OUTSIDE nixpkgs though.  For example, one of my personal packages is affected, which causes me to discover this bug.
