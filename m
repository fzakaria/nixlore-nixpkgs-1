From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.20.0 -> 1.21.0
Date: Fri, 16 Aug 2024 18:49:16 +0000
Message-ID: <334914.c2293994446@nixpkgs.nixlore.dev>
In-Reply-To: <334914@nixpkgs.nixlore.dev>
References: <334914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334914#issuecomment-2293994446
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flagging as security related, it seems to include the fix for CVE-2024-43167 and CAMP and CacheFlush issues.

https://lists.nlnetlabs.nl/pipermail/unbound-users/2024-August/008377.html


Given the number of rebuilds, could you please rebase on staging? 
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
