From: "twitchy0" <twitchy0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nyxt bundled dependencies
Date: Tue, 09 Jul 2024 02:00:14 +0000
Message-ID: <321845.c2216206342@nixpkgs.nixlore.dev>
In-Reply-To: <321845@nixpkgs.nixlore.dev>
References: <321845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321845#issuecomment-2216206342
X-GitHub-Login: twitchy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to execute remote commands on nyxt when building with these changes. The issue in master is suspected to be a bug in the underlying library alexandria. Nyxt avoids the bug by pinning their version of alexandria.
https://github.com/atlas-engineer/nyxt/issues/3388
