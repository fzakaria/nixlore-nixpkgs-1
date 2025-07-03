From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestream: fix CVE-2024-41254 by adding SSH host key verification
Date: Thu, 03 Jul 2025 14:40:11 +0000
Message-ID: <421926.r2983461803@nixpkgs.nixlore.dev>
In-Reply-To: <421926@nixpkgs.nixlore.dev>
References: <421926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421926#pullrequestreview-2983461803
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Here's how I understand the situation.

The CVE was reported to Litestream In August 2024, in [this issue](https://github.com/benbjohnson/litestream/issues/602), which has gotten no reply so far.

In October 2024, a pull request was created [here](https://github.com/benbjohnson/litestream/pull/609).

Someone then commented on the PR that this issue had already been fixed in an unreleased commit in 2022, see [here](https://github.com/benbjohnson/litestream/commit/f6c859061bfd7ccc2a21fcde3e9f0eb9ad98cd5e).

That commit includes changes that are seemingly unrelated to the CVE, but not many.

The whole thing is a bit puzzling (why this has never been released) and I don't have an opinion on whether a `fetchpatch` would be better or a manual patch. I didn't even know about `fetchpatch` since I'm not such a regular contributor myself.

I'll give this approval from my side but ultimately defer all decision authority to people who know more about how Nixpkgs handles this typically.

Reviewed-by: cideM <cideM@users.noreply.github.com>
