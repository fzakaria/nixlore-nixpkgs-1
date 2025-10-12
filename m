From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raysession: add legacy-cgi dependency to fix runtime error on start
Date: Sun, 12 Oct 2025 11:52:56 +0000
Message-ID: <424559.c3394246170@nixpkgs.nixlore.dev>
In-Reply-To: <424559@nixpkgs.nixlore.dev>
References: <424559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424559#issuecomment-3394246170
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 424559` Commit: [`1f010285ae0b50d845acd6ba3229d2da136fe488`](https://github.com/NixOS/nixpkgs/commit/1f010285ae0b50d845acd6ba3229d2da136fe488) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f010285ae0b50d845acd6ba3229d2da136fe488..pull/424559/head)) Merge: [`13d5223caac5e31f7c5d6abb8bd24bfddb912b02`](https://github.com/NixOS/nixpkgs/commit/13d5223caac5e31f7c5d6abb8bd24bfddb912b02)
> 
> Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18436327320

This seems to be a result of GitHub Actions no longer having the eval results on which packages get a rebuild, not on the changes being faulty
