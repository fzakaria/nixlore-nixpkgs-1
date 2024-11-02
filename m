From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.duckdb-engine: 0.13.2 -> 0.13.4
Date: Sat, 02 Nov 2024 13:15:34 +0000
Message-ID: <352852.c2452987158@nixpkgs.nixlore.dev>
In-Reply-To: <352852@nixpkgs.nixlore.dev>
References: <352852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352852#issuecomment-2452987158
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this relate to #352864?

I tried to indicate that in the PR description:

> jupysql (which has duckdb-engine as dependency) will continue to fail, and is failing with the existing duckdb-engine release (0.13.2).

Originally I thought this might fix the `jupysql` issue, but it doesn't. I did the upgrade anyway, so I thought'd I just push it up for review.
