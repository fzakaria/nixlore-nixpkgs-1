From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Fri, 19 Jan 2024 23:02:42 +0000
Message-ID: <281819.c1901267385@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1901267385
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see an issue: This PR targets `nixos-23.11`, but that branch is maintained by CI -- humans should merge to `release-23.11` instead (and then those commits will be merged into nixos-23.11 after CI testing succeeds).

Please mark the PR as draft, rebase onto `release-23.11` and un-draft again. (Drafting prevents notification spam.)
