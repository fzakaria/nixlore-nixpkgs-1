From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 07 Mar 2025 01:20:58 +0000
Message-ID: <351056.rc1984264541@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1978509801@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1978509801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1984264541
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json b/pkgs/applications/editors/emacs/elisp-packages/elisp-archives-table.json

I have tried to use associative arrays, but they did not translate so well with my idea of "nested associative arrays".

When searching for pure Bash solutions implementing nested arrays, the results were too hackish.
Here is [an example from Stack Overflow](https://stackoverflow.com/questions/25221078/nested-associative-arrays-in-bash).

Among them, someone suggested to use JSON+jq instead, and it worked nicely.
