From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestream: add CVE-2024-41254 to knownVulnerabilities
Date: Fri, 30 Aug 2024 21:27:55 +0000
Message-ID: <337800.r2273521595@nixpkgs.nixlore.dev>
In-Reply-To: <337800@nixpkgs.nixlore.dev>
References: <337800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337800#pullrequestreview-2273521595
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For reference it seems to have been spotted by upstream a while ago: https://github.com/benbjohnson/litestream/commit/f6c859061bfd7ccc2a21fcde3e9f0eb9ad98cd5e

The fix is not present in the v0.3.x release tags.

I'm favorable into merging this because even if we backport the change it will require the users to provide the host key to solve the issue and we are not in a good position to document or communicate that.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
