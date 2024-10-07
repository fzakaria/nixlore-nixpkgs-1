From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.2.5 -> 17.2.8
Date: Mon, 07 Oct 2024 16:13:55 +0000
Message-ID: <346343.r2352407325@nixpkgs.nixlore.dev>
In-Reply-To: <346343@nixpkgs.nixlore.dev>
References: <346343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346343#pullrequestreview-2352407325
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We've updated gitlab on our fork as well and come to a very similar result: https://github.com/flyingcircusio/nixpkgs/commit/1a4ac073de5f6c533f3929c97994125a60d68a29

This update has been successfully tested on our staging system, with 2 differences:
- in our case, `repo_hash` is SRI-ecoded
- we cannot vouch for the container registry, as we haven't pulled in that component update yet.

Reviewed-by: osnyx <osnyx@users.noreply.github.com>
