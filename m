From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: Add missing dependency on bash
Date: Sat, 12 Apr 2025 03:25:13 +0000
Message-ID: <397961.r2762000719@nixpkgs.nixlore.dev>
In-Reply-To: <397961@nixpkgs.nixlore.dev>
References: <397961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397961#pullrequestreview-2762000719
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~I have confirmed that this patch (verbatim) works on NixOS 24.11 (which seems to have a broken authentik currently?).~~ (nevermind that, I seem to be hitting two issues in two different settings)

lgtm, ~~backport would be appreciated~~

Edit: for anyone stumbling across this issue because authentik broke on 24.11, you're probably looking for this: #398060
With that I'll withdraw from this PR.

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
