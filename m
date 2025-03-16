From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrs: fix src hash
Date: Sun, 16 Mar 2025 22:24:08 +0000
Message-ID: <389869.r2688838646@nixpkgs.nixlore.dev>
In-Reply-To: <389869@nixpkgs.nixlore.dev>
References: <389869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389869#pullrequestreview-2688838646
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> which is the same rev as the tag

It is not, the tag points at https://github.com/joshrotenberg/adrs/commit/b9fd0ec27ff44e307df3d09f0bc3d23ccbac1467, the parent of which is https://github.com/joshrotenberg/adrs/commit/9ffcadfcc7c014b158e7ad54374172cb0dd6df53. I believe that upstream initially tagged the new version, then noticed the github workflow not working and proceeded to fix it and delete the old tag and create a new one, instead of creating a 0.3.1. Related update PR was https://github.com/NixOS/nixpkgs/pull/380769.

That said, fixing the hash is good.

Reviewed-by: antonmosich <antonmosich@users.noreply.github.com>
