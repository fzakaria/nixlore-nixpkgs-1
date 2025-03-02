From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: add patch to fix QIF import
Date: Sun, 02 Mar 2025 16:14:03 +0000
Message-ID: <386397.r2652763133@nixpkgs.nixlore.dev>
In-Reply-To: <386397@nixpkgs.nixlore.dev>
References: <386397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386397#pullrequestreview-2652763133
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Patch looks good, but should be fetched from [upstream](https://github.com/Gnucash/gnucash/commit/6531d3e46b7bee1add61aa6c6aaf8fb1f889a586.patch?full_index=1) (https://github.com/Gnucash/gnucash/commit/6531d3e46b7bee1add61aa6c6aaf8fb1f889a586) rather than being vendored.

Upstream tagged one of the bugs marked as duplicate instead of the bug you linked, but it is the same patch afaict.
