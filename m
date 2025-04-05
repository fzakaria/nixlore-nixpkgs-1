From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11] authentik,authentik.outposts.{ldap,radius}: 2024.12.1 -> 2024.12.4
Date: Sat, 05 Apr 2025 20:51:12 +0000
Message-ID: <394899.c2781090030@nixpkgs.nixlore.dev>
In-Reply-To: <394899@nixpkgs.nixlore.dev>
References: <394899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394899#issuecomment-2781090030
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do the following when manually backporting changes:
- mention in the PR description which other PR you are backporting
- cherry-pick with `-x`, which will put the commit reference in the new commit message and allow the "check cherry-picks" job to work.

This is also documented: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

---

If this is not updated on master, yet, the PR needs to target that first.
