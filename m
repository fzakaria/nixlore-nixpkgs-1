From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Sun, 18 Feb 2024 16:10:20 +0000
Message-ID: <289135.c1951372925@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1951372925
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed sry ! when the number of rebuilds > 2000, we usually target the "staging" branch, which becomes available in nixos-unstable 1/2 weeks later. Can you target staging (convert the PR first to draft avoids pinging dozens of people when making a mistake so I recommand that) https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging and then I will merge.
