From: "kmogged" <kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buckets: init at 0.71.1
Date: Sun, 04 Feb 2024 15:32:05 +0000
Message-ID: <278182.c1925795659@nixpkgs.nixlore.dev>
In-Reply-To: <278182@nixpkgs.nixlore.dev>
References: <278182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278182#issuecomment-1925795659
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this pull request for 4 reasons.
1. The upcoming v0.73.3 version is not backwards compatible with previous versions of the application. Once opened by v0.73.3 the budget files can no longer be opened by older versions. I'd prefer to introduce buckets to nixpkgs without a breaking change.
2. An update to NixOS broke the v0.72.1 version I'm currently using and results in blank windows. Again, I'd prefer to release with v0.73.3, which resolves this issue.
3. v0.72.1 introduced a bug, which resulted in the application not opening half the time. I worked with upstream to resolve this bug, which is patched in the beta. That is why I'd prefer to wait for the v0.73.3 beta to be released as stable. Again, opting for the more stable version as first release.
4. I would also like to test and include the ARM64 version, which just released with v0.72.1

I'm hoping with all the improvements, newer electron the v0.73.3 overall works better for everyone regardless of platform.
